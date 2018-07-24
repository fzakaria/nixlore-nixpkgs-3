From: "kschweppe" <kschweppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice: theme is not applied & fonts are broken
Date: Tue, 24 Jul 2018 11:37:22 +0000
Message-ID: <43801.c407375263@nixpkgs.nixlore.dev>
In-Reply-To: <43801@nixpkgs.nixlore.dev>
References: <43801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43801#issuecomment-407375263
X-GitHub-Login: kschweppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem (clean 18.03 install). Setting `SAL_USE_VCLPLUGIN=kde4` as described [here](https://wiki.archlinux.org/index.php/LibreOffice#Theme) fixes it for me (any of gtk/gkt3/kde4 seem to work).
