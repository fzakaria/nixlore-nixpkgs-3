From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 13:08:53 +0000
Message-ID: <26250.c305181194@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305181194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's required at least on some places, as we (want to) share 32-bit binaries for both platforms.  Maybe it will be easier to always use only driver-32 name for 32-bit binaries.
