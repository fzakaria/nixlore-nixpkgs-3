From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Mon, 05 Sep 2022 20:10:42 +0000
Message-ID: <76615.c1237430729@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-1237430729
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `systemsettings`
installing "plasma style" works for me with nixpkgs b00aa8ded743862adc8d6cd3220e91fb333b86d3

also works for the `catppuccin` themes
("scratchy" dark theme and "itchy" light theme)

removing themes fails with

> removing theme failed: error: plugin x is not installed
