From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install ghc-7.8.4 on Mac Os : Yosemite
Date: Wed, 14 Jan 2015 18:20:23 +0000
Message-ID: <5768.c69963935@nixpkgs.nixlore.dev>
In-Reply-To: <5768@nixpkgs.nixlore.dev>
References: <5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5768#issuecomment-69963935
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this error is exactly what indicates that the command-line tools have not been installed.

Run these two commands:
- `xcode-select --install`
- `sudo clang`

Once both work, you should be good to go.
