From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.2.4 -> 2.3.1
Date: Thu, 17 Nov 2016 09:23:11 +0000
Message-ID: <11196.c261196116@nixpkgs.nixlore.dev>
In-Reply-To: <11196@nixpkgs.nixlore.dev>
References: <11196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11196#issuecomment-261196116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can do a nixpkgs-wide override easily enough, via `packageOverrides`. Only it will likely cause a mass rebuild, and maybe even lots of failures (who knows?).
