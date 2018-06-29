From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.txtorcon: 0.20.0 -> 18.0.0
Date: Fri, 29 Jun 2018 11:18:55 +0000
Message-ID: <42754.c401325410@nixpkgs.nixlore.dev>
In-Reply-To: <42754@nixpkgs.nixlore.dev>
References: <42754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42754#issuecomment-401325410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42754&attempt_id=7c943921-d089-43cc-aeef-1708473f6943)

Attempted: python2.pkgs.txtorcon, python3.pkgs.txtorcon

Partial log (click to expand)
```
/nix/store/9frsjh1cnklk1x9qa7ysskciwkglcc9k-python2.7-txtorcon-18.0.0
    " been resolved to '{}'".format(hsdir, abs_hsdir)
/nix/store/44y0kf2b4hrsf9l3sm2xbp5bc85db6by-python3.6-txtorcon-18.0.0

test/test_onion.py::OnionServiceTest::test_unknown_version
  /build/txtorcon-18.0.0/txtorcon/onion.py:158: UserWarning: Onions service directory (test.test_onion/OnionServiceTest/test_unknown_version/hxkxmz9q/temp) is relative and has been resolved to '/build/txtorcon-18.0.0/test.test_onion/OnionServiceTest/test_unknown_version/hxkxmz9q/temp'
    " been resolved to '{}'".format(hsdir, abs_hsdir)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============== 612 passed, 1 skipped, 17 warnings in 6.91 seconds ==============
```
