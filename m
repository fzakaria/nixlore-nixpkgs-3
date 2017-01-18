From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 12:23:47 +0000
Message-ID: <21953.c273462007@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273462007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Distros do seem to be moving to `*-modesetting` by default, but in NixOS it depends on users &ndash; what they put into their config AFAIK.

Intel hasn't released a "stable version" of their driver for years.  I don't understand what they expect people to use.  We currently use a git snapshot from September 2016 (that one is *not* auto-generated). We could update it, but I've got no clue how to select a good version, especially as "bigger" distros are dropping it altogether.
