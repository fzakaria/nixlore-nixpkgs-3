From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm 0.19.1
Date: Mon, 21 Oct 2019 18:46:45 +0000
Message-ID: <71538.c544653231@nixpkgs.nixlore.dev>
In-Reply-To: <71538@nixpkgs.nixlore.dev>
References: <71538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71538#issuecomment-544653231
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that because of some haskell dependency that's requiring an older ghc version?

- ansi-terminal-0.10.1 from stack configuration does not match >=0.8.2 && <0.9  (latest matching version is 0.8.2)
- json must match >=0.9.3 && <0.10, but the stack configuration has no specified version  (latest matching version is 0.9.3)
- optparse-applicative-0.15.1.0 from stack configuration does not match >=0.14.3.0 && <0.15  (latest matching version is 0.14.3.0)
