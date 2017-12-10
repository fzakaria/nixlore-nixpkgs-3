From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: Don't choke if there is no lib output
Date: Sun, 10 Dec 2017 23:34:43 +0000
Message-ID: <32549.c350591140@nixpkgs.nixlore.dev>
In-Reply-To: <32549@nixpkgs.nixlore.dev>
References: <32549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32549#issuecomment-350591140
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This let's `gnat` start building, but while it builds there is a frequent message:
```
/nix/store/aij7jgjqkll4jm2ga90iplfp04n5idsl-gentoo-gnatboot-wrapper-4.1/nix-support/utils.sh: line 17: @extraPathTests@: command not found
```
