From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add site.tmac to fix man page coloring
Date: Tue, 11 Jul 2017 05:50:09 +0000
Message-ID: <27061.c314330032@nixpkgs.nixlore.dev>
In-Reply-To: <27061@nixpkgs.nixlore.dev>
References: <27061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27061#issuecomment-314330032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa: this causes a blocker problem &ndash; `nixos-rebuild --help | grep SYNOPSIS` won't work anymore, breaking `tests.misc.*`.  I don't know why that would happen, as it shows OK even when I pipe that into `less` or `cat`...
