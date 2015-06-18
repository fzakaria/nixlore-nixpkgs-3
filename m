From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: illegible PDF font rendering
Date: Thu, 18 Jun 2015 11:43:21 +0000
Message-ID: <8360.c113126567@nixpkgs.nixlore.dev>
In-Reply-To: <8360@nixpkgs.nixlore.dev>
References: <8360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8360#issuecomment-113126567
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An upstream bug then, it seems. Judging from https://code.google.com/p/chromium/issues/detail?id=479400#c11, it might be worked around by not using system freetype. /cc maintainers @goibhniu, @chaoflow, @aszlig.
