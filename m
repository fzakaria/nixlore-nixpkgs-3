From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix darwin build
Date: Mon, 19 Mar 2018 06:24:26 +0000
Message-ID: <37347.c374112695@nixpkgs.nixlore.dev>
In-Reply-To: <37347@nixpkgs.nixlore.dev>
References: <37347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37347#issuecomment-374112695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37347&attempt_id=35243b4b-9ad3-4bb7-8a76-689e2e57e69a)

Attempted: python3Packages.pycurl

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 11 tests deselected ==============================
====== 337 passed, 5 skipped, 11 deselected, 1 warnings in 50.57 seconds =======
/nix/store/wdypn8gfyqn3wisqqchd60chsz9rgz9v-python3.6-pycurl-7.43.0.1
part1part2
```
