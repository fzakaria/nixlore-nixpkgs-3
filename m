From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: allow caller to override CARGO_HTTP_CAINFO
Date: Fri, 13 Mar 2020 19:31:32 +0000
Message-ID: <82496.r374560025@nixpkgs.nixlore.dev>
In-Reply-To: <82496@nixpkgs.nixlore.dev>
References: <82496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82496#pullrequestreview-374560025
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should be wrapping with cacert at all.

The fixed-output build of `buildRustPackage` that fetches cargo dependencies should probably depend on it directly instead.
