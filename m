From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of webkitgtk24
Date: Sat, 22 Oct 2016 13:18:21 +0000
Message-ID: <18312.c255527946@nixpkgs.nixlore.dev>
In-Reply-To: <18312@nixpkgs.nixlore.dev>
References: <18312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18312#issuecomment-255527946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's mainly upstream not adding support; I've got no idea why that goes so slowly. As a consequence, e.g. the latest Debian (unstable) [still defaults to 2.4.x](https://packages.debian.org/source/sid/webkitgtk), and even [same](https://www.archlinux.org/packages/extra/x86_64/webkitgtk2/) in [Arch](https://www.archlinux.org/packages/extra/x86_64/webkitgtk/).
