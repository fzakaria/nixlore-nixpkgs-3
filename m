From: "hdhog" <hdhog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kvm module exception and VirtualBox modules issue in linux 4.19.108
Date: Sun, 15 Mar 2020 08:28:28 +0000
Message-ID: <82083.c599181784@nixpkgs.nixlore.dev>
In-Reply-To: <82083@nixpkgs.nixlore.dev>
References: <82083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82083#issuecomment-599181784
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.19.109 contains this bug
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.109, NixOS, 19.09.2257.64565f9d8ff (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2257.64565f9d8ff, home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
