From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: 0.6.1 -> 0.6.2
Date: Thu, 23 Nov 2017 03:08:31 +0000
Message-ID: <31944.r78621177@nixpkgs.nixlore.dev>
In-Reply-To: <31944@nixpkgs.nixlore.dev>
References: <31944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31944#pullrequestreview-78621177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
    raise Error('Failed to execute external script: %s' % error)
Error: Failed to execute external script: [Errno 8] Exec format error

----------------------------------------------------------------------
Ran 31 tests in 1.871s

FAILED (errors=1)
builder for '/nix/store/fw04dx00vxyqy5pd0iqdppq61d49p469-simp_le-client-0.6.2.drv' failed with exit code 2
error: build of '/nix/store/fw04dx00vxyqy5pd0iqdppq61d49p469-simp_le-client-0.6.2.drv' failed on ‘mac1’
error: build of ‘/nix/store/fw04dx00vxyqy5pd0iqdppq61d49p469-simp_le-client-0.6.2.drv’ failed
```
