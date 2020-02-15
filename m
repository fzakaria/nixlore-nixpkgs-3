From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 3.0.5 -> 3.0.6
Date: Sat, 15 Feb 2020 21:53:12 +0000
Message-ID: <80108.c586644734@nixpkgs.nixlore.dev>
In-Reply-To: <80108@nixpkgs.nixlore.dev>
References: <80108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80108#issuecomment-586644734
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 80108` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- ib-controller

  2 package built:
- run-scaled
  - xpra

`ib-controller` is broken but that's unrelated to this update.
xpra launches and looks good but I didn't test it much. The release notes look harmless, though.
