From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes if "Remember Password" is checked
Date: Sun, 11 Feb 2018 14:02:15 +0000
Message-ID: <34844.c364753830@nixpkgs.nixlore.dev>
In-Reply-To: <34844@nixpkgs.nixlore.dev>
References: <34844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34844#issuecomment-364753830
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention/test an important detail...

I'm using the native runtime. If I run steam via nix-shell (which I'm pretty sure gives me steam-runtime instead of NixOS'), Steam runs fine. Which makes me think dbus might not be the issue after all. I will try to inspect steam-run's environment and compare it between native and steam runtimes :/
