From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.zig.fetchDeps: init
Date: Mon, 28 Dec 2026 16:06:27 +0000
Message-ID: <605835.r6533003034@nixpkgs.nixlore.dev>
In-Reply-To: <605835@nixpkgs.nixlore.dev>
References: <605835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605835#pullrequestreview-6533003034
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works. Tested by running following commands on `aarch64-darwin` and `aarch64-linux` at commit `8a914d173190`:
```sh
nix-build --option sandbox relaxed -A tests.zig.fetchDeps
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
