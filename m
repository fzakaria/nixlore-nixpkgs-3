From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Thu, 28 Nov 2019 06:20:37 +0000
Message-ID: <74295.c559358451@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-559358451
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pygtk and python2 are deprecated. The underlying libraries don't have maintainers, so it doesn't matter if they're broken yet.

I think it is a pretty strong claim (there are some upstream-unmaintained packages that caused no trouble in ten years), but it is not needed to make the point anyway: all versions of pango are slightly broken, and they are also incompatible with each other, so I agree that pygtk does actively create a pain.
