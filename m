From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 19 Sep 2017 23:51:22 +0000
Message-ID: <26805.c330705457@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-330705457
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I would greatly appreciate it if you describe the way you test cross compilation. How do you quickly check after a new edit that cross compilation works? How to perform a more thorough check? What derivations do you prefer to cross compile to run on a different machine or in an emulator, and how do you copy and run them? What cross platforms do you test (e.g. Linux → macOS, Linux amd64 → Linux arm64, Linux → Windows)?

(The only documentation about cross compilation that I know of is at https://nixos.org/nixpkgs/manual/#chap-cross and https://web.archive.org/web/20160911070230/https://nixos.org/wiki/CrossCompiling )
