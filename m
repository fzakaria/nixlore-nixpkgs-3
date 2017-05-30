From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: inherit preUnpack
Date: Tue, 30 May 2017 05:56:08 +0000
Message-ID: <26206.c304781813@nixpkgs.nixlore.dev>
In-Reply-To: <26206@nixpkgs.nixlore.dev>
References: <26206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26206#issuecomment-304781813
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `postUnpack` might be useful for injecting a `Cargo.lock` file
(required by `fetch-cargo-deps`) for packages that exclude it from
their source repositories.
