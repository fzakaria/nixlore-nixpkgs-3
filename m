From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/iftop: fix non-deterministic failure
Date: Thu, 31 May 2018 11:24:11 +0000
Message-ID: <41309.c393499642@nixpkgs.nixlore.dev>
In-Reply-To: <41309@nixpkgs.nixlore.dev>
References: <41309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41309#issuecomment-393499642
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 so in the second test it would make more sense to install the package but not enable the module, so we can see the capability setting actually makes a difference. I'll give that a try.
