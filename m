From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Sun, 16 Feb 2020 20:49:11 +0000
Message-ID: <79713.c586751035@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-586751035
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in any case, it's a problem that plasma doesn't set this correctly and of course that we get segfaults when using the proper theme.

@peterhoeg Do you have any idea how Plasma is supposed to set this? I don't see reference to `QT_QUICK_CONTROLS_STYLE` in any obvious place. The segfault with the theme set is likely due to some plugin mismatch.
