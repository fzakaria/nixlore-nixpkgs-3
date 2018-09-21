From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 3.1.0 -> 4.1.0, fix tests
Date: Fri, 21 Sep 2018 18:54:22 +0000
Message-ID: <47142.c423637838@nixpkgs.nixlore.dev>
In-Reply-To: <47142@nixpkgs.nixlore.dev>
References: <47142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47142#issuecomment-423637838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47142&attempt_id=fb3757d0-2659-4b34-990a-65a432575e5b)

Attempted: devpi-client

Partial log (click to expand)
```
SKIP [1] testing/test_list_remove.py:129: devpi-server before 4.6.0 didn't support deleting single release files.
SKIP [1] testing/test_main.py:57: condition: sys.version_info < (3,)

=============================== warnings summary ===============================
<undetermined location>
  Module already imported so cannot be rewritten: _pytest.pytester

-- Docs: https://docs.pytest.org/en/latest/warnings.html
====== 188 passed, 3 skipped, 1 deselected, 1 warnings in 963.63 seconds =======
/nix/store/sbc86j0ypm7hf8ixchpfy0basss4fgzl-devpi-client-4.1.0
```
