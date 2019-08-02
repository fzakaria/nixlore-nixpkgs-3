From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-pantheon-shell: Fix setting lightdm background
Date: Fri, 02 Aug 2019 20:15:55 +0000
Message-ID: <64273.c517831048@nixpkgs.nixlore.dev>
In-Reply-To: <64273@nixpkgs.nixlore.dev>
References: <64273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64273#issuecomment-517831048
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, i thought i had to backport the commit also, but it's already there. Then it's easy to test.

I can confirm this works also on stable. Thanks!

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.03.173221.9ca57dc9171 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.173221.9ca57dc9171, nixos-hardware, nixos-unstable-19.09pre186857.239fffc90d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
