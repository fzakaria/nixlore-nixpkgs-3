From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: declarative drives
Date: Mon, 25 Feb 2019 06:20:04 +0000
Message-ID: <55645.c466886154@nixpkgs.nixlore.dev>
In-Reply-To: <55645@nixpkgs.nixlore.dev>
References: <55645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55645#issuecomment-466886154
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed `useBootLoader` for me (which consequently also fixed plymouth not working in qemu; for some reason you need grub for that)
