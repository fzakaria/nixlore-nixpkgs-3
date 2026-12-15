From: "t-monaghan" <t-monaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: 2.34.0 -> 2.37.0
Date: Tue, 15 Dec 2026 03:52:13 +0000
Message-ID: <600090.c7722764866@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090#issuecomment-7722764866
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600090`
Commit: `d2664bf502d8b355120f24d5ff85a0d5d4190782`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- sesh

---

sesh
<pre>testing.tRunner.func1.2({0x101475768, 0xca1fce45400})
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2125 +0x1a0
testing.tRunner.func1()
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2128 +0x2c8
panic({0x101475768?, 0xca1fce45400?})
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/runtime/panic.go:859 +0x120
net/http/httptest.newLocalListener()
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/net/http/httptest/server.go:226 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/net/http/httptest/server.go:284
net/http/httptest.NewServer({0x1014d14c0, 0x1014d6660})
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/net/http/httptest/server.go:267 +0x28
github.com/joshmedeski/sesh/v2/links.TestMarkdown(0xca1fcefd688)
	/nix/var/nix/builds/nix-76361-1496633792/source/links/markdown_test.go:13 +0x3c
testing.tRunner(0xca1fcefd688, 0x1014d65c8)
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2195 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/kv03fz2kv2wg3g3829mqrihds313qysg-go-1.27.4/share/go/src/testing/testing.go:2260 +0x3b8
FAIL	github.com/joshmedeski/sesh/v2/links	0.731s
FAIL</pre>
