From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several packages have sbin folders
Date: Sun, 21 Aug 2016 16:20:24 +0000
Message-ID: <11939.c241266764@nixpkgs.nixlore.dev>
In-Reply-To: <11939@nixpkgs.nixlore.dev>
References: <11939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11939#issuecomment-241266764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In all the cases above it's just a `sbin -> bin` symlink, as there's that hook moving stuff around. It doesn't seem likely to me that someone would really want to eliminate all `sbin` references, as it's nontrivial work with risks of breakage and very little to gain IMHO.

(Also, contrary to `/usr` merge that is quite common nowadays, I haven't noticed any other distro getting rid of `sbin`.)
