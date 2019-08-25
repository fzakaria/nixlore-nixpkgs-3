From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add verifyCargoDeps option
Date: Sun, 25 Aug 2019 11:55:28 +0000
Message-ID: <67387.c524624111@nixpkgs.nixlore.dev>
In-Reply-To: <67387@nixpkgs.nixlore.dev>
References: <67387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67387#issuecomment-524624111
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to want to [change the Cargo.lock format](https://github.com/rust-lang/rust/pull/63579), so there could be spurious hash invalidations.
