From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Mon, 16 Mar 2020 11:15:19 +0000
Message-ID: <80960.c599479769@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-599479769
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working system with 20.03 from nixpkgs master at about 26. Jan 2020.
```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.14, NixOS, 20.03.git.8d44794 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/home/user/nixpkgs`
```
After pulling nixpkgs master and doing `nixos-rebuild switch --upgrade` yesterday, my pavucontrol does not show any cards, and only dummy inputs.
