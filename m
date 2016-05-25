From: "AmatCoder" <AmatCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paxmarks aren't applied
Date: Wed, 25 May 2016 07:08:12 +0000
Message-ID: <15492.c221490984@nixpkgs.nixlore.dev>
In-Reply-To: <15492@nixpkgs.nixlore.dev>
References: <15492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15492#issuecomment-221490984
X-GitHub-Login: AmatCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that deleting the dummy implementation of the paxmark function on
`pkgs/stdenv/generic/setup.sh` ([here](https://github.com/NixOS/nixpkgs/blob/3e387c3e005c87566b5403d24c86f71f4945a79b/pkgs/stdenv/generic/setup.sh#L374)) flags are applied, so it isn't being overwritten by setup hook from `paxctl` package.
