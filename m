From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig config/cache derivation for when fonts are required during build-time
Date: Wed, 17 May 2017 06:17:30 +0000
Message-ID: <25828.c301996373@nixpkgs.nixlore.dev>
In-Reply-To: <25828@nixpkgs.nixlore.dev>
References: <25828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25828#issuecomment-301996373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it is working and that I just forgot setting `FONTCONFIG_FILE`. Next up seems how to get matplotlib to build its cache in a directory it can actually write to. I'll keep this open till it is fully working.
