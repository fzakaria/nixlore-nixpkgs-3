From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: micro: can't copy text
Date: Sun, 29 Nov 2020 00:37:22 +0000
Message-ID: <72905.c735310647@nixpkgs.nixlore.dev>
In-Reply-To: <72905@nixpkgs.nixlore.dev>
References: <72905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72905#issuecomment-735310647
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still reproducible.

![Screenshot from 2020-11-29 01-34-39](https://user-images.githubusercontent.com/91113/100529047-78442080-31e3-11eb-9ec3-a5b3b60bab1a.png)

The editor says that is has copied the selected lines internally, but when i try to paste it, it uses the system clipboard.

A workaround is to install xclip, so the editor copies the lines to the systems clipboard. That has also the advantage, that you can paste into other programs.

---

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1721.896270d629e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09.1721.896270d629e, nixos-hardware, nixos-unstable-21.03pre251123.b839d4a8557"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
