From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt icons do not appear
Date: Sun, 17 Feb 2019 22:38:10 +0000
Message-ID: <17964.c464519971@nixpkgs.nixlore.dev>
In-Reply-To: <17964@nixpkgs.nixlore.dev>
References: <17964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17964#issuecomment-464519971
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still works for me, using GNOME 3 now.

`nix run nixpkgs.openshot-qt -c openshot-qt`

![screenshot from 2019-02-17 23-35-43](https://user-images.githubusercontent.com/91113/52920457-cccb2400-330c-11e9-9f57-a6eea6bb9afa.png)

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.2137.168cbb39691 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.2137.168cbb39691, nixos-hardware, nixos-unstable-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
