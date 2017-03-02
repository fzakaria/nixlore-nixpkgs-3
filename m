From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild results in system shutdown
Date: Thu, 02 Mar 2017 09:04:01 +0000
Message-ID: <23357.c283596410@nixpkgs.nixlore.dev>
In-Reply-To: <23357@nixpkgs.nixlore.dev>
References: <23357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23357#issuecomment-283596410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're attempting to switch from 16.03 to 17.03, I'd *personally* recommend to use `nixos-rebuild boot` for such big upgrades instead of `nixos-rebuild switch`.  (That is not to say we don't want it to work, but it just *is* less reliable for large changes.)
