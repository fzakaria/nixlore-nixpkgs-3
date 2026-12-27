From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prometheus-borgmatic-exporter: bump package and add myself as maintainer
Date: Sun, 27 Dec 2026 21:37:38 +0000
Message-ID: <608222.c8131077732@nixpkgs.nixlore.dev>
In-Reply-To: <608222@nixpkgs.nixlore.dev>
References: <608222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608222#issuecomment-8131077732
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227213738.SGmkpam-v21_pY_YZMenvHSbz1sc6D-9lOl90X30uHI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608222 --tests`
Commit: `414c57d2b64c908cd42df3d3b9aedd69dd8f286e`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- prometheus-borgmatic-exporter.tests.borgmatic

  ✅ 1 package built:

- prometheus-borgmatic-exporter

---

prometheus-borgmatic-exporter.tests.borgmatic
<pre>  File &quot;/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 173, in main
    with Driver(
         ~~~~~~^
        config=config,
        ^^^^^^^^^^^^^^
    ...&lt;4 lines&gt;...
        interactive=bool(args.interactive),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ) as driver:
    ^
  File &quot;/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 239, in __enter__
    self._init_nspawn_environment()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 275, in _init_nspawn_environment
    subprocess.run([&quot;ln&quot;, &quot;-s&quot;, &quot;/run&quot;, &quot;/var/run&quot;], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;ln&#x27;, &#x27;-s&#x27;, &#x27;/run&#x27;, &#x27;/var/run&#x27;]&#x27; returned non-zero exit status 1.</pre>
