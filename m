From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Sat, 01 Dec 2018 03:56:48 +0000
Message-ID: <47608.c443397088@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-443397088
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also getting a blank UI:

![y-11-30-195323](https://user-images.githubusercontent.com/734316/49323994-bebdf200-f4d9-11e8-8445-4d498452045d.png)

I get the same results with the following methods:

- `nix-env -i zoom-us`
- The above script
-  `NIXPKGS_ALLOW_UNFREE=1 nix run -f https://github.com/nixos/nixpkgs/archive/master.tar.gz -u PATH zoom-us -c zoom-us`

Environment info:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(shosti): `"nixos-18.09-18.09.932.09195057114"`
 - channels(root): `"nixos-18.09.1420.5d4a1a3897e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
