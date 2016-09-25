From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Sun, 25 Sep 2016 16:35:58 +0000
Message-ID: <18856.c249431624@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249431624
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~gsi-openssh:
- one of the items seems to just be supporting GSI authentication. I don't know what that is; I found [this](http://grid.ncsa.illinois.edu/ssh/) but that's based on 7.1p2, which is old/has vulnerabilities, so I don't think packaging it is useful/necessary.
- the other item was fixed in 7.2/7.2p2.~~ (Ticked, thank you! -- @grahamc)
