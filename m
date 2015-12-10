From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Thu, 10 Dec 2015 13:09:06 +0000
Message-ID: <11594.c163609537@nixpkgs.nixlore.dev>
In-Reply-To: <11594@nixpkgs.nixlore.dev>
References: <11594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11594#issuecomment-163609537
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar I'd argue that no locale should actually be "wrong". nox should just detect the situation and set a reasonable one with a warning to stderr along with a link to how to set it "correctly". Programs should degrade gracefully.
