From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.enableFontDir` doesn't produce a fonts directory
Date: Thu, 26 May 2016 20:42:19 +0000
Message-ID: <15194.c221988508@nixpkgs.nixlore.dev>
In-Reply-To: <15194@nixpkgs.nixlore.dev>
References: <15194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15194#issuecomment-221988508
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is fixed by https://github.com/joachifm/nixpkgs/commit/b24e58a82ba3323ca0aa4db80a80e7725c7ff21d. I don't use nor really care about this feature, though, so I have no idea whether linking `X11-fonts` into `current-system/sw/share` really does anything useful ...
