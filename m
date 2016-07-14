From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace unrar with unarchiver
Date: Thu, 14 Jul 2016 06:10:03 +0000
Message-ID: <16868.c232565488@nixpkgs.nixlore.dev>
In-Reply-To: <16868@nixpkgs.nixlore.dev>
References: <16868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16868#issuecomment-232565488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7z's rar support is based on unrar, so it does suffer from the same licensing problems. I'd be very suspicious about any RAR-unpacking tool claiming to have a completely free license, but reading Debian's copyright file is enough to me.
