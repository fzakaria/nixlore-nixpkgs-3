From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whois command doesn't show up-to-date info
Date: Mon, 04 Mar 2019 02:16:39 +0000
Message-ID: <56796.c469095227@nixpkgs.nixlore.dev>
In-Reply-To: <56796@nixpkgs.nixlore.dev>
References: <56796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56796#issuecomment-469095227
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer, following the POLA, the default behaviour of the packages should be such that the user is not surprised by the behaviour.

BTW, does the command `whois somesite.org` provide expected result for you when using the Nix version of `whois`?
