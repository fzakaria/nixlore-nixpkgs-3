From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Thu, 14 May 2020 17:21:03 +0000
Message-ID: <79713.c628775987@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-628775987
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking the commit from #80521 and setting `QT_QUICK_CONTROLS_STYLE=Plasma` makes it work for me.

Why we have to set that variable, I cannot say. If somebody else can confirm that it fixes it for them, we can fix the nixos module as a workaround.
