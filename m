From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre segfault on start on master
Date: Sun, 18 Sep 2016 17:26:50 +0000
Message-ID: <18535.c247860939@nixpkgs.nixlore.dev>
In-Reply-To: <18535@nixpkgs.nixlore.dev>
References: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535#issuecomment-247860939
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think so. I worked around my problems by getting rid of incompatible `~/.nix-profile/lib/libQt5*` versions. (It may apply to `/run/current-system/sw/lib/libQt5*` as well, as I had none.)
