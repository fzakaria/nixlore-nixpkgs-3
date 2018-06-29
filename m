From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.txtorcon: 0.20.0 -> 18.0.0
Date: Fri, 29 Jun 2018 11:19:20 +0000
Message-ID: <42754.c401325492@nixpkgs.nixlore.dev>
In-Reply-To: <42754@nixpkgs.nixlore.dev>
References: <42754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42754#issuecomment-401325492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42754&attempt_id=47d9543e-2ce6-4394-b9e4-2fdbb8316a82)

Attempted: python2.pkgs.txtorcon, python3.pkgs.txtorcon

Partial log (click to expand)
```
    " been resolved to '{}'".format(hsdir, abs_hsdir)

test/test_onion.py::OnionServiceTest::test_unknown_version
  /build/txtorcon-18.0.0/txtorcon/onion.py:158: UserWarning: Onions service directory (test.test_onion/OnionServiceTest/test_unknown_version/qn4mgcil/temp) is relative and has been resolved to '/build/txtorcon-18.0.0/test.test_onion/OnionServiceTest/test_unknown_version/qn4mgcil/temp'
    " been resolved to '{}'".format(hsdir, abs_hsdir)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============= 612 passed, 1 skipped, 17 warnings in 13.53 seconds ==============
/nix/store/7ysyhi5xkc43b4vkda6pq5j2mv5s7mas-python2.7-txtorcon-18.0.0
/nix/store/mqs8knhly2z3rjsf23lrj44dpgclqs1g-python3.6-txtorcon-18.0.0
```
