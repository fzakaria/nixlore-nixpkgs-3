From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sat, 15 Dec 2018 13:57:23 +0000
Message-ID: <47932.c447570496@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-447570496
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's documented [in the manual](https://nixos.org/nixpkgs/manual/#sec-steam-play).  I didn't know the error shows _this_ kind of message (now) :-/

Perhaps we could wrap steam with a script that checks it and throws a more helpful message or something...
