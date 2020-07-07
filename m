From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Tue, 07 Jul 2020 19:49:40 +0000
Message-ID: <78451.c655088862@nixpkgs.nixlore.dev>
In-Reply-To: <78451@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#issuecomment-655088862
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 78451` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- operator-sdk

Manually:
- [x] `./results/operator-sdk/bin/.operator-sdk-wrapped --help` ok
- [x] `grep WARN logs/operator-sdk.log` empty
- [x] `grep ERR logs/operator-sdk.log` empty
