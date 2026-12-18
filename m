From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja: 2.8.0 -> 2.9.1
Date: Fri, 18 Dec 2026 18:47:36 +0000
Message-ID: <604335.c7850126967@nixpkgs.nixlore.dev>
In-Reply-To: <604335@nixpkgs.nixlore.dev>
References: <604335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604335#issuecomment-7850126967
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604335 --additional-package vikunja.tests`
Commit: `fdfcf4c53f0be70599d0c9a5a9fd4cd482db7776`

---
### `x86_64-linux`

  ✅ 1 test built:

- vikunja.tests.vikunja

  ✅ 2 packages built:

- vikunja
- vikunja-desktop

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- vikunja.tests.vikunja

  ✅ 2 packages built:

- vikunja
- vikunja-desktop

---

vikunja.tests.vikunja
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
