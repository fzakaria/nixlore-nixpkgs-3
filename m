From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BOINC: WUProp tasks fail
Date: Mon, 22 Jul 2019 13:32:22 +0000
Message-ID: <26389.c513792633@nixpkgs.nixlore.dev>
In-Reply-To: <26389@nixpkgs.nixlore.dev>
References: <26389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26389#issuecomment-513792633
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it is fixed.

![Screenshot from 2019-07-22 15-30-13](https://user-images.githubusercontent.com/91113/61636342-b77c6c00-ac95-11e9-9553-95573cb4f943.png)

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173165.55b8860aa20 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.173165.55b8860aa20, nixos-hardware, nixos-unstable-19.09pre185259.362be9608c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
