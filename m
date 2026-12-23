From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 23 Dec 2026 15:02:47 +0000
Message-ID: <578494.c7997405937@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#issuecomment-7997405937
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578494`
Commit: `f07d5a186490b9429dfa8791e48c69ba690ed53d`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 4 packages failed to build:

- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

tests.testers.nixosTest-example
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 610, in succeed
    (status, out) = self.execute(command, timeout=timeout)
                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1422, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

tests.testers.lycheeLinkCheck.network
<pre>  File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 610, in succeed
    (status, out) = self.execute(command, timeout=timeout)
                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/kz6c09f2alvm70bdw2iklrifr7y5dpgn-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1422, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
