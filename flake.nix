{
    inputs = { } ;
    outputs =
        { self } :
            {
                lib =
                    { input ? x : x , output ? x : x } :
                        let
                            implementation =
                                { lib , ... } @module :
                                    let
                                        identified = input module ;
                                        in
                                            with identified ;
                                                {
                                                    options.secrets =
                                                        {
                                                            files =
                                                                lib.mkOption
                                                                    {
                                                                        default = { } ;
                                                                        type =
                                                                            let
                                                                                node = lib.types.oneOf [ ( lib.types.attrsOf node ) ( lib.types.listOf node ) lib.types.str ] ;
                                                                                in node ;
                                                                    } ;
                                                            utilities =
                                                                {
                                                                    make-password =
                                                                        lib.mkOption
                                                                            {
                                                                                default =
                                                                                    pkgs.writeShellApplication
                                                                                        {
                                                                                            name = "make-password" ;
                                                                                            runtimeInputs = [ pkgs.coreutils pkgs.mkpasswd ] ;
                                                                                            text =
                                                                                                ''
                                                                                                    if [[ "$#" -ne 1 ]]
                                                                                                    then
                                                                                                        echo "Usage: hash-password-file FILE" >&2
                                                                                                        exit 2
                                                                                                    fi
                                                                                                    umask 077
                                                                                                    mkpasswd > "$1"
                                                                                                '' ;
                                                                                        } ;
                                                                                type = lib.types.package ;
                                                                            } ;
                                                                } ;
                                                        } ;
                                                } ;
                            in
                                {
                                    check = check ;
                                    checks = checks ;
                                    implementation = output implementation ;
                                } ;
            } ;
}