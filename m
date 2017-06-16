From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: optionally preserve directory symlinks
Date: Fri, 16 Jun 2017 22:51:55 +0000
Message-ID: <25148.c309156967@nixpkgs.nixlore.dev>
In-Reply-To: <25148@nixpkgs.nixlore.dev>
References: <25148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25148#issuecomment-309156967
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh I think it may be best to just merge this with the backwards compatibility in place.  I don't personally feel that I understand this code well enough to warrant hitting people downstream with substantive changes, even though I do agree that the old behavior is probably wrong.  In the future, if we want to change the default behavior to be this behavior, it will be very easy.
