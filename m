From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Thu, 03 Sep 2015 07:58:10 +0000
Message-ID: <6366.c137370950@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-137370950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no, the fontconfig defaults all allow subpixel rendering by default (thanks to you IIRC). It has to be something else.

I started systemsettings5; there the antialiasing was set as "system default", but after forcing it, I newly got subpixel rendering in konsole but not in okular PDFs. BTW, icons aren't shown for me in the icon-view of systemsettings5 and settings from 4 isn't carried over, but those are not at all important to me.
