From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sun, 29 Mar 2015 17:27:23 +0000
Message-ID: <7047.c87448411@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87448411
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Fixes shown here for clarity: https://github.com/codyopel/nixpkgs/compare/ffmpeg-darwin...henrytill:ffmpeg-darwin~~

Also tested  `ffmpeg_0_10` with these fixes, and it seems to build and function as expected, and  the results of `otool -L ./result/bin/*` all look good.
