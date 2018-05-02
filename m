From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-gi Haskell package fails to build
Date: Wed, 02 May 2018 02:57:55 +0000
Message-ID: <37724.c385851084@nixpkgs.nixlore.dev>
In-Reply-To: <37724@nixpkgs.nixlore.dev>
References: <37724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37724#issuecomment-385851084
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @PierreR Ah, so I suspect that what needs to happen is that we need to add gi-gdkx11 to this list. I think that we'll also need a few more to be added farther along in the build process. gi-libdbusmenu and gi-gdkpixbuf are also needed.
