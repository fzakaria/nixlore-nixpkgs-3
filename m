From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-boot: port builder to python3
Date: Sun, 02 Oct 2016 07:53:56 +0000
Message-ID: <19102.c250958961@nixpkgs.nixlore.dev>
In-Reply-To: <19102@nixpkgs.nixlore.dev>
References: <19102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19102#issuecomment-250958961
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately `nixos/tests/boot-stage1.nix` does not cover systemd-boot. The Qemu tests do not use a dedicated boot loader.
