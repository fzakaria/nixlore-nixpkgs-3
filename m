From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling texture floats in Mesa
Date: Mon, 20 Mar 2017 22:12:27 +0000
Message-ID: <24116.c287914526@nixpkgs.nixlore.dev>
In-Reply-To: <24116@nixpkgs.nixlore.dev>
References: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116#issuecomment-287914526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I think we can allow (potentially) patented stuff even into the default drivers.  Most users should be at no risk, especially within the EU.  Note that in case of freetype we do include code with patent risks.  With mesa we've been dragging the default for many years now, since ee0822153a.

But, to be sure, we already have `hardware.opengl.s3tcSupport` option so we can do it similarly.  (Or perhaps generalize it to both/all mesa patent risks.)
