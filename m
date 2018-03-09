From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrasendrescher: 1.0 -> 1.2.2b
Date: Fri, 09 Mar 2018 17:33:49 +0000
Message-ID: <36661.c371884298@nixpkgs.nixlore.dev>
In-Reply-To: <36661@nixpkgs.nixlore.dev>
References: <36661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36661#issuecomment-371884298
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks fishy:


```console
$ /nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/bin/pd
phrasen|drescher 1.2.2b - the passphrase cracker
Copyright (C) 2008 Nico Leidecker; http://www.leidecker.info
Usage: /nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/bin/pd plugin [options] credentials
Please choose a plugin first or use -h for more help
Available plugins:
cannot open plugin directory /nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/lib/phrasendrescher: No such file or directory
Set the plugin directory in the environment variable PD_PLUGINS if required.
$ find /nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/share
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/share/man
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/share/man/man1
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/share/man/man1/pd.1.gz
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/bin
/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/bin/pd
```
