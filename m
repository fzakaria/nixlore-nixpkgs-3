From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Sun, 28 Sep 2014 10:10:55 +0000
Message-ID: <2050.c57081008@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-57081008
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no, it does work. I forgot to clear the `FONTCONFIG_FILE` variable that we pointlessly set all the time. Note that even current (master) apps do work well without setting it.
