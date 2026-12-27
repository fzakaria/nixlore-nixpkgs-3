From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qtile: 0.37.1 -> 0.38.0
Date: Sun, 27 Dec 2026 02:15:40 +0000
Message-ID: <605981.c8109594258@nixpkgs.nixlore.dev>
In-Reply-To: <605981@nixpkgs.nixlore.dev>
References: <605981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605981#issuecomment-8109594258
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605981`
Commit: `8d4176f0525c2eb5effeaffea1766ab711193775`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- python314Packages.qtile-extras

  ✅ 3 packages built:

- nixpkgs-manual
- python314Packages.qtile
- python314Packages.qtile-bonsai

---

python314Packages.qtile-extras
<pre>test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager12]
test/layout/decorations/test_border_decorations.py::test_window_decoration[1-x11-manager13]
test/widget/test_groupbox2.py::test_screen_focus[x11-gbmanager0-2]
  /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=581) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layout/decorations/test_border_decorations.py: 7 warnings
test/widget/test_tooltip.py: 1 warning
test/widget/test_tvhwidget.py: 3 warnings
test/widget/test_unitstatus.py: 1 warning
  /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=598) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_visualiser.py::test_open_private_mmap_rejects_foreign_owner - AttributeError: &#x27;types.SimpleNamespace&#x27; object has no attribute &#x27;st_size&#x27;
FAILED test/widget/test_visualiser.py::test_open_private_mmap_rejects_group_or_world_writable[33204] - AttributeError: &#x27;types.SimpleNamespace&#x27; object has no attribute &#x27;st_size&#x27;
FAILED test/widget/test_visualiser.py::test_open_private_mmap_rejects_group_or_world_writable[33190] - AttributeError: &#x27;types.SimpleNamespace&#x27; object has no attribute &#x27;st_size&#x27;
= 3 failed, 355 passed, 2 skipped, 2 xfailed, 235 warnings, 10 rerun in 48.16s =
Default terminal has not been found.</pre>
