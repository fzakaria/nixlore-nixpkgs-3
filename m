From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tlslite-ng: init at 0.7.5, migrate tlslite references to it, delete tlslite
Date: Mon, 10 Dec 2018 12:22:00 +0000
Message-ID: <51664.c445797119@nixpkgs.nixlore.dev>
In-Reply-To: <51664@nixpkgs.nixlore.dev>
References: <51664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51664#issuecomment-445797119
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package is unmaintained and not used by anything, I don't think it should be in Nixpkgs at all. I'd prefer the derivation be deleted. It's never going to be fixed, (and in fact, since it's security-relevant, never _should_ be fixed since it's unmaintained), so there's no benefit for us to continue to carry the code.
