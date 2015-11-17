From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Tue, 17 Nov 2015 14:24:53 +0000
Message-ID: <11079.c157384804@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-157384804
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington:  You replied on IRC that jack1 is not supported on NixOS.
If that is so, why do we even have it?

You also asked if jack1 has advantages over jack2.
There are a couple of trade-offs:
https://github.com/jackaudio/jackaudio.github.com/wiki/Q_difference_jack1_jack2

Also from that page: "Programs compiled against Jack 1 will work with Jack 2 without recompile (and vice versa)."
So that answers my question on whether it even COULD work as is on NixOS.
