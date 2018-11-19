From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Mon, 19 Nov 2018 23:03:26 +0000
Message-ID: <50490.c440074048@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-440074048
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b I like the idea of shipping the wordlist gzipped but we will have to send a patch upstream (or maybe @caffix can help us with it) to first un-gzip the file if it ends with `.gz` [here](https://github.com/OWASP/Amass/blob/935e6d5a0b80b1763609373482c0ee1b87bb745a/cmd/amass/main.go#L230-L250).
