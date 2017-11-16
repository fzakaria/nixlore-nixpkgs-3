From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix ACME TOS hash mismatch
Date: Thu, 16 Nov 2017 17:33:22 +0000
Message-ID: <31745.r77200544@nixpkgs.nixlore.dev>
In-Reply-To: <31745@nixpkgs.nixlore.dev>
References: <31745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31745#pullrequestreview-77200544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
    raise Error('Failed to execute external script: %s' % error)
Error: Failed to execute external script: [Errno 8] Exec format error

----------------------------------------------------------------------
Ran 31 tests in 0.256s

FAILED (errors=1)
builder for '/nix/store/wdbw92la30w362p38yykhzx94y2zk9ry-simp_le-client-0.6.1.drv' failed with exit code 2
error: build of '/nix/store/wdbw92la30w362p38yykhzx94y2zk9ry-simp_le-client-0.6.1.drv' failed on ‘mac1’
error: build of ‘/nix/store/wdbw92la30w362p38yykhzx94y2zk9ry-simp_le-client-0.6.1.drv’ failed
```
