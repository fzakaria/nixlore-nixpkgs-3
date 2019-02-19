From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 11:49:30 +0000
Message-ID: <56046.c465099410@nixpkgs.nixlore.dev>
In-Reply-To: <56046@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#issuecomment-465099410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libudev` is an alias for `systemd`.  I don't expect that will change anytime soon, so you can use that directly like other packages.  Using `udev` would work as well, as that's not implemented as an alias ATM.
