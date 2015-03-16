From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: happy-1.19.5 test suite fails for me on Fedora 21
Date: Mon, 16 Mar 2015 20:18:06 +0000
Message-ID: <6687.c81915274@nixpkgs.nixlore.dev>
In-Reply-To: <6687@nixpkgs.nixlore.dev>
References: <6687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6687#issuecomment-81915274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then `build-chroot-dirs` is a crucial option. On NixOS it is generated reasonably, but on other distros I guess one has to do it in some other way. Having `/bin/sh=...` well defined in there is important IIRC (including the whole closure).
