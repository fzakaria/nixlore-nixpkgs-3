From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Thu, 13 Sep 2018 09:26:07 +0000
Message-ID: <46488.c420943005@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420943005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=c1934a5e-e9ec-4ac1-a7f8-669565167ec5)

Attempted: python27Packages.restview, python36Packages.restview

Partial log (click to expand)
```
Doctest: restview.restviewhttp.SyntaxHighlightingHTMLTranslator.link_local_files ... ok
parse_address (restview.restviewhttp)
Doctest: restview.restviewhttp.parse_address ... ok

----------------------------------------------------------------------
Ran 74 tests in 0.458s

OK
/nix/store/zw129pjs2dk2n02kc4salx6lfbrrzp2m-python2.7-restview-2.9.1
/nix/store/vvzqhjiy9zkjjzyxwhp3wvj1vjrwczig-python3.6-restview-2.9.1
```
