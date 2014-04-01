From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Tue, 01 Apr 2014 19:02:23 +0000
Message-ID: <2050.c39244893@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-39244893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the answer is **yes**, as docs http://www.freedesktop.org/software/fontconfig/fontconfig-user.html say:

> FONTCONFIG_FILE is used to override the default configuration file.
> FONTCONFIG_PATH is used to override the default configuration directory.

The `/etc/fonts-nix` was only meant by me for easy system-wide extending by additive changes (which is what e.g. infinality's fontconfig rules are IIRC).
