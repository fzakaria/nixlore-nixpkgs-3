From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emoji Fonts Crash st
Date: Fri, 20 Sep 2019 11:22:11 +0000
Message-ID: <69073.c533514036@nixpkgs.nixlore.dev>
In-Reply-To: <69073@nixpkgs.nixlore.dev>
References: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073#issuecomment-533514036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we could use a font with fallbacks, though I'm not sure I can produce a change like that in a timely fashion. And `enableDefaultFonts` is enabled when `xserver` is enabled.
