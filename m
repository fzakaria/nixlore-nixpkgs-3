From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.2.1 -> 8.3
Date: Sun, 09 Jun 2019 12:59:35 +0000
Message-ID: <61545.c500210129@nixpkgs.nixlore.dev>
In-Reply-To: <61545@nixpkgs.nixlore.dev>
References: <61545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61545#issuecomment-500210129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm hoping this fixes #51293

Darwin seems [worsened](https://hydra.nixos.org/job/nixpkgs/trunk/gdb.x86_64-darwin), actually, blocking nixpkgs-unstable channel ATM:
> darwin-nat.c:39:10: fatal error: 'bfd/mach-o.h' file not found
