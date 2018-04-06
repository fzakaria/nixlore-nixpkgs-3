From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Fri, 06 Apr 2018 23:11:10 +0000
Message-ID: <35513.c379407560@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-379407560
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This belive this broke the [systemd-cryptsetup-generator](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix)

The binary is no longer able to find `libsystemd-shared-237.so`.

@jtojnar Any idea how to fix this?
