From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Thu, 02 Aug 2018 12:34:31 +0000
Message-ID: <43260.c409910549@nixpkgs.nixlore.dev>
In-Reply-To: <43260@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#issuecomment-409910549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43260&attempt_id=fdbfcfc0-3498-4806-b074-90828fb9a6a9)

Attempted: python2.pkgs.sumo, python3.pkgs.sumo

Partial log (click to expand)
```
Check path format conversion from seekpath ... ok
test_seekpath_kpath_load (tests_symmetry.test_seekpath_kpath.SeekpathKpathTestCase)
Check path generation from structure with seekpath ... ok

----------------------------------------------------------------------
Ran 14 tests in 1.457s

OK
/nix/store/cymp8m5xm8kh1aqi5c3pigzgmsqih0zc-python2.7-sumo-1.0.9
/nix/store/jsqjxvnq1642hk381gcjrrhcm0d9720n-python3.6-sumo-1.0.9
```
