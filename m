From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix install script errors on high sierra 10.13.4 (17E199)
Date: Wed, 18 Apr 2018 20:31:14 +0000
Message-ID: <39115.c382519461@nixpkgs.nixlore.dev>
In-Reply-To: <39115@nixpkgs.nixlore.dev>
References: <39115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39115#issuecomment-382519461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So homebrew has been working. It was previously installed to my machine:
```
 brew --version
Homebrew 1.6.1
Homebrew/homebrew-core (git revision fe1bd; last commit 2018-04-18)
```
Modifying system level paths with SIP seems like an uphill battle. I wonder if there could be a way to run the macOS installer for single users and install it entirely within their home directory? This could be an inordinate amount of work so am not sure if it is worth taking on. I like installers that operate entirely within the home directory given my working mac environment. I am quite restricted as to system level modifications, so keeping things isolated to my home directory makes installing packages easier.
