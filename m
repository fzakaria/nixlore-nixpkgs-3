From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey build problem
Date: Tue, 26 Nov 2013 19:38:05 +0000
Message-ID: <1279.c29324549@nixpkgs.nixlore.dev>
In-Reply-To: <1279@nixpkgs.nixlore.dev>
References: <1279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1279#issuecomment-29324549
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe he means our expression, i.e. -A pkgs.spidermonkey_185. That one is used in polkit now, so a dependency of much X stuff. If that is so, then this is probably a build impurity.

Is this non-NixOS and without chroot builds?
