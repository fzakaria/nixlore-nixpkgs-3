From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Wed, 06 Jun 2018 18:14:10 +0000
Message-ID: <41589.c395164136@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-395164136
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/30670

I'd personally prefer to get rid of the `default_cxx_stdlib_compile` attribute and it's crazy conditional.
