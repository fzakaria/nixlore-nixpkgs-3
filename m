From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool does not work in XFCE
Date: Tue, 19 Dec 2017 10:06:09 +0000
Message-ID: <5298.c352697207@nixpkgs.nixlore.dev>
In-Reply-To: <5298@nixpkgs.nixlore.dev>
References: <5298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5298#issuecomment-352697207
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same error. Even if it opens, GNOME tweak tool would never work outside of GNOME, this is an upstream issue which we don't have control over.

Also, "middle click to lower window" is seemingly disabled by default in the latest Chromium (on Xfce), I can't reproduce the problem in Chromium ticket 132061 linked above, it's also marked as fixed.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.5, NixOS, 18.03.git.ab1d2a5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"overlay, nixos-18.03pre122666.afe9649210c"`
 - channels(chronos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
