From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] surrealdb: 3.3.5 -> 4.0.2; surrealdb-surrealkv: drop package; surrealdb-rocksdb: drop package
Date: Tue, 29 Dec 2026 23:37:10 +0000
Message-ID: <609135.c8203568031@nixpkgs.nixlore.dev>
In-Reply-To: <609135@nixpkgs.nixlore.dev>
References: <609135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609135#issuecomment-8203568031
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609135 --tests`
Commit: `8bebe5e1df64c781e1ae298a2ac1384385bdaa13`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- surrealdb-rocksdb
- surrealdb-surrealkv

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 2 tests built:

- surrealdb.tests.version
- nixpkgs-manual.tests.manpage-urls

  ✅ 2 packages built:

- nixpkgs-manual
- surrealdb

---
### `aarch64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- surrealdb-rocksdb
- surrealdb-surrealkv

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 2 tests built:

- nixpkgs-manual.tests.manpage-urls
- surrealdb.tests.version

  ✅ 2 packages built:

- surrealdb
- nixpkgs-manual

---
### `aarch64-darwin`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- surrealdb-surrealkv
- surrealdb-rocksdb

  ❌ 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  ✅ 1 test built:

- surrealdb.tests.version

  ✅ 2 packages built:

- nixpkgs-manual
- surrealdb

---

nixpkgs-manual.tests.manpage-urls
<pre>  File &quot;/nix/store/c240z2k3bg73g6f0g6a40n1dnn1fad6f-manpage-urls.py&quot;, line 59, in main
    count[await status]+=1
          ^^^^^^^^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/asyncio/tasks.py&quot;, line 646, in _wait_for_one
    return f.result() if resolve else f
           ~~~~~~~~^^
  File &quot;/nix/store/c240z2k3bg73g6f0g6a40n1dnn1fad6f-manpage-urls.py&quot;, line 32, in check
    async with session.head(url) as resp:
               ~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 1756, in __aenter__
    self._resp: _RetType_co = await self._coro
                              ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 900, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 858, in _connect_and_send_request
    raise ConnectionTimeoutError(
        f&quot;Connection timeout to host {req.url}&quot;
    ) from exc
aiohttp.client_exceptions.ConnectionTimeoutError: Connection timeout to host https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html</pre>
