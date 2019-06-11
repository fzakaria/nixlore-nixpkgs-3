From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: update build config and php package
Date: Tue, 11 Jun 2019 10:04:02 +0000
Message-ID: <62783.c500775467@nixpkgs.nixlore.dev>
In-Reply-To: <62783@nixpkgs.nixlore.dev>
References: <62783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62783#issuecomment-500775467
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Why are you looking to generate the parsers with `re2c`? What functionality is missing that gets added? I've noticed several times when compiling libraries the warning that `re2c` is unavailable but I don't know what adding it does.
