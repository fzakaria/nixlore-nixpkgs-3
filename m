From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use LLVM 6 with llvm-hs, don't run tests on Darwin.
Date: Sat, 04 Aug 2018 21:29:21 +0000
Message-ID: <44468.r143394449@nixpkgs.nixlore.dev>
In-Reply-To: <44468@nixpkgs.nixlore.dev>
References: <44468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44468#pullrequestreview-143394449
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please change the commit message to match the contributing guidelines? I think it should be something like haskellPackages.llvm-hs: use llvm 6, don't run tests on darwin. Also currently OfBorg says this doesn't evaluate, so please take a look at that.
