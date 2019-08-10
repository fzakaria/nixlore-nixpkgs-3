From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: 1.9.9 -> 1.9.12, 1.10.4 -> 1.10.6 [19.03 backport]
Date: Sat, 10 Aug 2019 15:42:09 +0000
Message-ID: <66440.c520158479@nixpkgs.nixlore.dev>
In-Reply-To: <66440@nixpkgs.nixlore.dev>
References: <66440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66440#issuecomment-520158479
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, we do have `nixos/tests/subversion.nix` but I can't see it linked as an attribute.

Yeah, it looks like it should be removed because it references a file which doesn't exist and it uses the deprecated `services.httpd.extraSubservices`.
