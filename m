From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ fails to build on darwin
Date: Tue, 31 Mar 2015 17:49:46 +0000
Message-ID: <7078.c88186443@nixpkgs.nixlore.dev>
In-Reply-To: <7078@nixpkgs.nixlore.dev>
References: <7078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7078#issuecomment-88186443
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel 

libXi seems to include `X11/extensions/Xfixes.h`, which is missing. Do you happen to know which Xorg library has this header? `inputproto` doesn't seem to help.

Thanks!
