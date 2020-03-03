From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: cross compilation of glibc fails
Date: Tue, 03 Mar 2020 15:52:50 +0000
Message-ID: <80754.c594022025@nixpkgs.nixlore.dev>
In-Reply-To: <80754@nixpkgs.nixlore.dev>
References: <80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80754#issuecomment-594022025
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not tried, this is just a guess: Would it work to set `NIX_x86_64_apple_darwin_LDFLAGS` instead of `NIX_LDFLAGS`?
