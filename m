From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 10 Dec 2017 22:32:05 +0000
Message-ID: <26805.c350587112@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-350587112
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, and this is less urgent cause no mass rebuild, I am not sure what the "emulation" GNU ld is supposed to use for MIPS (in particular our old fuloong mini-pc platform).

See https://github.com/NixOS/nixpkgs/pull/26805/files#diff-9df0bc35caced15504a927965a905d1aR179 for where this should go
