From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Thu, 22 Jun 2017 01:06:43 +0000
Message-ID: <26668.c310246955@nixpkgs.nixlore.dev>
In-Reply-To: <26668@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#issuecomment-310246955
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re @LnL7's point: I agree. Really what I'm after is for my system-wide `erl` to be R19 and for LFE to be built with R19 too. I think I could instead include `beam.interpreters.erlangR19` in my `systemPackages` and override (or build a separate) LFE to use R19. If nothing else, I think some related examples in the docs would be highly beneficial.
