From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:48:17 +0000
Message-ID: <12672.c176856340@nixpkgs.nixlore.dev>
In-Reply-To: <12672@nixpkgs.nixlore.dev>
References: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672#issuecomment-176856340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fontbhttf` is there on purpose, as it's available anyway as a fallback font. (That's the only available thing when fonts.conf fails to validate for some reason, such as having different format due to you being on a non-nixos.)

I've got no idea what are those `*dpi` bitmap fonts for.
