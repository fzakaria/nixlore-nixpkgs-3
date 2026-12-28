From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: add override workaround
Date: Mon, 28 Dec 2026 20:27:22 +0000
Message-ID: <608364.c8163308006@nixpkgs.nixlore.dev>
In-Reply-To: <608364@nixpkgs.nixlore.dev>
References: <608364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608364#issuecomment-8163308006
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228202722.XgDqaE66L8Dzo85MiuMb0OHKKSHM8_3o5X7WF8C8BuA@z>

You can preserve the override interface with some hack, see `pkgs/by-name/gr/grub2_efi/package.nix` for an example.
