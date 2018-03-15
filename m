From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: 2.21 -> 2.26
Date: Thu, 15 Mar 2018 13:06:56 +0000
Message-ID: <37099.c373369287@nixpkgs.nixlore.dev>
In-Reply-To: <37099@nixpkgs.nixlore.dev>
References: <37099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37099#issuecomment-373369287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37099&attempt_id=5abc037b-ffc9-48c9-a3b5-5cc6839cbb5f)

Attempted: s3ql

Partial log (click to expand)
```
tests/t6_upgrade.py::TestPlainUpgrade::test[True] SKIPPED                [ 99%]
tests/t6_upgrade.py::TestPlainUpgrade::test[False] SKIPPED               [100%]

=============================== warnings summary ===============================
None
  pytest-catchlog plugin has been merged into the core, please remove it from your requirements.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============= 321 passed, 30 skipped, 1 warnings in 90.06 seconds ==============
/nix/store/rkms0h08sfvsbpz7yp7fikhd272g28p2-s3ql-2.26
```
