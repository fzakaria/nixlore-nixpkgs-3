From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.typing-extensions fails to build
Date: Thu, 22 Apr 2021 06:21:25 +0000
Message-ID: <66660.c824572591@nixpkgs.nixlore.dev>
In-Reply-To: <66660@nixpkgs.nixlore.dev>
References: <66660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66660#issuecomment-824572591
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently does build.

```sh
nixpkgs on release-20.09
❯ nix-build -A python27Packages.typing-extensions
these paths will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/rksf3s6mm8pmpnpjhil9prwivdvnydcj-python2.7-typing_extensions-3.7.4.3
copying path '/nix/store/rksf3s6mm8pmpnpjhil9prwivdvnydcj-python2.7-typing_extensions-3.7.4.3' from 'https://cache.nixos.org'...
/nix/store/rksf3s6mm8pmpnpjhil9prwivdvnydcj-python2.7-typing_extensions-3.7.4.3
```
