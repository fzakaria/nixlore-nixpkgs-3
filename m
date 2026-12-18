From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-lts: 7.0.2-unstable-2026-11-27 -> 7.0.2-unstable-2026-12-18
Date: Fri, 18 Dec 2026 18:53:30 +0000
Message-ID: <604344.c7850265818@nixpkgs.nixlore.dev>
In-Reply-To: <604344@nixpkgs.nixlore.dev>
References: <604344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604344#issuecomment-7850265818
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604344 --additional-package incus-lts.tests`
Commit: `f814c4cee71d7eab11524c1030b6606126a24f12`

---
### `x86_64-linux`

  ✅ 1 test built:

- incus-lts.tests

  ✅ 1 package built:

- incus-lts

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- incus-lts.tests

  ✅ 1 package built:

- incus-lts

---

incus-lts.tests
<pre>    ^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 497, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1446, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
