From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.12 -> 1.4.13
Date: Fri, 25 Oct 2019 00:59:29 +0000
Message-ID: <71939.r306937546@nixpkgs.nixlore.dev>
In-Reply-To: <71939@nixpkgs.nixlore.dev>
References: <71939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71939#pullrequestreview-306937546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be a regression on darwin, according to this run on hydra:
https://hydra.nixos.org/eval/1550505?filter=xapian&compare=1550386&full=#tabs-still-succeed
