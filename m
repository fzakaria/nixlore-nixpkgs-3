From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Fri, 28 Aug 2020 17:11:07 +0000
Message-ID: <77752.c682938500@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-682938500
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asdf8dfafjk 
As a *compiler-independent* tool, I think we cannot benefit a lot from using dist from rust toolchain.

In nixpkgs, we have only stable rustc and cargo, bootstrapped from previous stable version.
That's quite a long time between two stable release of rust, but rust-analyzer could be more actively updated.
