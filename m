From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 17:44:59 +0000
Message-ID: <600960.c7708352659@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#issuecomment-7708352659
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214174459.TO9UxjtPX0XMU6MA5jeDZEX-FIXW4OfpyKUctcGzV2c@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600960 --tests`
Commit: `ac72fc0e2b05adca1e0264de7dc61182e270bca6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pocket-id.tests.pocket-id

  ✅ 1 package built:

- pocket-id

---

pocket-id.tests.pocket-id
<pre>machineSqlite # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
machineSqlite # [2026-12-14T17:42:18Z INFO  virtiofsd] Client disconnected, shutting down
machineSqlite # [2026-12-14T17:42:18Z INFO  virtiofsd] Client disconnected, shutting down
machineSqlite # [2026-12-14T17:42:18Z INFO  virtiofsd] Client disconnected, shutting down
[7.54s] (finished: cleanup, in 0.05 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 196, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 466, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 424, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
AssertionError</pre>
