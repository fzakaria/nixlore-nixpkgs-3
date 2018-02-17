From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Sat, 17 Feb 2018 00:37:33 +0000
Message-ID: <35028.c366398321@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366398321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. Since the file name (`texgyrepagella-math.otf`) rather than font name is specified, Fontconfig is not invoked and the font is loaded directly from the TeX Live installation.

This is the piece I was missing. Now it makes sense.

I would actually prefer to use Fontconfig even for the Math fonts, since that is how I handle all other fonts. Would it be possible to change the file name to the `TeX Gyre Pagella Math` font name?
