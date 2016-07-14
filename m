From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Thu, 14 Jul 2016 05:16:51 +0000
Message-ID: <16752.c232558955@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232558955
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was on a not so great network yesterday so the download took forever and I didn't get to aapt. Looks like the `LD_LIBRARY_PATH` prefixing didn't go through. I preferred to keep zlib (and libXrandr) in `LD_LIBRARY_PATH` because it's more explicit but the preference is not strong. I'll play with it a bit more when I have a chance.
