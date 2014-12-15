From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus_font is not in fontcache
Date: Mon, 15 Dec 2014 15:19:30 +0000
Message-ID: <5340.c67008853@nixpkgs.nixlore.dev>
In-Reply-To: <5340@nixpkgs.nixlore.dev>
References: <5340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5340#issuecomment-67008853
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 32e41c22803fe00379d80b01e7914f9c0a506b22. The `allowBitmaps` option was incorrectly negated. Also fixed in `release-14.12` branch.
