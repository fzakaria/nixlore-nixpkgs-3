From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests: add some basic stdenv/cc-wrapper tests
Date: Tue, 05 Sep 2017 18:41:27 +0000
Message-ID: <28943.c327266040@nixpkgs.nixlore.dev>
In-Reply-To: <28943@nixpkgs.nixlore.dev>
References: <28943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28943#issuecomment-327266040
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, to support cross builds this would need some more work and it's probably a bit more tricky to get that working properly on hydra since it requires multiple platforms to test.
