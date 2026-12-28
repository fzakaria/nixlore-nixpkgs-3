From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: 10.6p2 -> 10.7p2
Date: Mon, 28 Dec 2026 21:32:07 +0000
Message-ID: <608642.rc5079081724@nixpkgs.nixlore.dev>
In-Reply-To: <608642.patch.c41e65831871@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev> <608642.patch.c41e65831871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642#discussion_r5079081724
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228213207.YH25RrKgvtHc8019HTn3TwWDFGq7ap3fF1iJX7uvECc@z>

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix

This is now `--with-experimental-ldns` (or might be worth dropping from 27.05 too)
