From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add fkill-cli
Date: Sat, 10 Nov 2018 17:46:57 +0000
Message-ID: <49308.c437602312@nixpkgs.nixlore.dev>
In-Reply-To: <49308@nixpkgs.nixlore.dev>
References: <49308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49308#issuecomment-437602312
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That must be the case, thank you. I hoped to save time, but should followed the instructions directly.

The commit I just made includes the full changes of `generate.sh`.

```
$ nix-build . -A nodePackages.fkill-cli
/nix/store/9k22xc23pf0r0jb9d1v3mgm2azq00fmb-node-fkill-cli-5.2.0
```
```
$ ls /nix/store/9k22xc23pf0r0jb9d1v3mgm2azq00fmb-node-fkill-cli-5.2.0/bin
fkill
```
```
$ /nix/store/9k22xc23pf0r0jb9d1v3mgm2azq00fmb-node-fkill-cli-5.2.0/bin/fkill
[fkill runs, working as intended as far as I can tell]
```

Thank you for the patience.
