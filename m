From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oh-my-zsh prompt error
Date: Fri, 22 May 2020 23:26:04 +0000
Message-ID: <88088.c632942298@nixpkgs.nixlore.dev>
In-Reply-To: <88088@nixpkgs.nixlore.dev>
References: <88088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88088#issuecomment-632942298
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing Is this still an issue? It doesn't seem to happen to me

```shell
~ took 5s λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13-hardened, NixOS, 20.09pre226148.0f5ce2fac0c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(nequi): `""`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


~ took 3s λ echo $SHELL
/nix/store/k1mja3s1q2d2sff7c5580a6603gbv7nz-zsh-5.8/bin/zsh
```
