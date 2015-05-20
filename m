From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attribute nodejs.interpreterName doesn't exist
Date: Wed, 20 May 2015 16:45:17 +0000
Message-ID: <7279.c103955272@nixpkgs.nixlore.dev>
In-Reply-To: <7279@nixpkgs.nixlore.dev>
References: <7279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7279#issuecomment-103955272
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output:

```
$ nix-env -qa
error: attribute ‘interpreterName’ missing, at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/web/nodejs/build-node-package.nix":7:16
```

Here is the output with `--show-trace`:

```
$ nix-env -qa --show-trace
error: attribute ‘interpreterName’ missing, at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/web/nodejs/build-node-package.nix":7:16
```

XD
