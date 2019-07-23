From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading EC2 from 18.09 to 19.03 fails
Date: Tue, 23 Jul 2019 15:52:01 +0000
Message-ID: <62824.c514270803@nixpkgs.nixlore.dev>
In-Reply-To: <62824@nixpkgs.nixlore.dev>
References: <62824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62824#issuecomment-514270803
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's basically happening to new instances that contain NVMe, for example `t3.nano` or `t3a.nano` etc:

The output of `nix-info`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.35, NixOS, 19.03.172286.8ea36d73256 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
