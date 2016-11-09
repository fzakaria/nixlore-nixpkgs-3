From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Wed, 09 Nov 2016 07:47:47 +0000
Message-ID: <18660.c259352408@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-259352408
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought of `overrideMkDerivation`, especially if we also changed `override` to `overrideCallPackage`, but the names would be very long.

Oh, I didn't recall `lib.extends`. We still don't have a way for the two-argument style on most places. Perhaps we should introduce some new parallel naming for using this more powerful style.
