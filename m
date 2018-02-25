From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nix.package = pkgs.nixUnstable) running basic nix-shell or nix-repl commands causes user to be logged out
Date: Sun, 25 Feb 2018 03:30:22 +0000
Message-ID: <35485.c368280104@nixpkgs.nixlore.dev>
In-Reply-To: <35485@nixpkgs.nixlore.dev>
References: <35485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35485#issuecomment-368280104
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching back and running the suggested command:

```
# nix run nixpkgs.nix-info --command nix-info -m | tee output.log 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
