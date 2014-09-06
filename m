From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Update to 7.8 and include Guile support.
Date: Sat, 06 Sep 2014 14:43:29 +0000
Message-ID: <3683.c54714130@nixpkgs.nixlore.dev>
In-Reply-To: <3683@nixpkgs.nixlore.dev>
References: <3683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3683#issuecomment-54714130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most people don't use gdb to debug guile stuff. Those understandably do not want those extra hundred megabytes. If you could avoid this blowup...

Maybe it would be possible to avoid the double build by some kind of multiple-output splitting. The build-time dependencies probably wouldn't be avoided, though.
