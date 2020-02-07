From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add deprecation notice for Perl VM tests
Date: Fri, 07 Feb 2020 23:33:46 +0000
Message-ID: <79335.c583660711@nixpkgs.nixlore.dev>
In-Reply-To: <79335@nixpkgs.nixlore.dev>
References: <79335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79335#issuecomment-583660711
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume most refactorings will first happen behind the scenes, and we should be able to keep API compatibility for at least the next release. (There might be new features, but code assuming the current framework should still work)

We might change subtest failure exit behaviour (https://github.com/NixOS/nixpkgs/pull/79328), but that won't affect overall test failure/success behaviour.
