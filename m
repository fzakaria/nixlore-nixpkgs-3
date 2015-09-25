From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: version string broken
Date: Fri, 25 Sep 2015 10:56:52 +0000
Message-ID: <9968.c143186970@nixpkgs.nixlore.dev>
In-Reply-To: <9968@nixpkgs.nixlore.dev>
References: <9968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9968#issuecomment-143186970
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
$ nix-env -qa syncthing
error: selector ‘syncthing’ matches no derivations
```
