From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backtick Glyph (`) overlapping/rendering error in Firefox
Date: Fri, 22 Nov 2019 00:29:34 +0000
Message-ID: <45621.c557333809@nixpkgs.nixlore.dev>
In-Reply-To: <45621@nixpkgs.nixlore.dev>
References: <45621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45621#issuecomment-557333809
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally found the culprit. It was `fonts.fontconfig.ultimate.enable`, which also caused other rendering issues.

`penultimate` in contrast seems to work fine.
