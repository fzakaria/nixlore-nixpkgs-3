From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacking: Preserve timestamps when copying files breaks zipfiles
Date: Sun, 31 Jan 2016 08:25:04 +0000
Message-ID: <12663.c177430216@nixpkgs.nixlore.dev>
In-Reply-To: <12663@nixpkgs.nixlore.dev>
References: <12663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12663#issuecomment-177430216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The supported range seems from 1980 for 128 years. Theoretically, we could change the format semantics, e.g. "wrap" the last 10 years into the 1970-80 period, preserving compatibility on the overlapping 118 years.
