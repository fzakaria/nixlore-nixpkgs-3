From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Thu, 13 Sep 2018 09:26:35 +0000
Message-ID: <46488.c420943129@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420943129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=8d64a6c1-5c8f-44b9-a931-f10510aafaa8)

Attempted: python27Packages.restview, python36Packages.restview

Partial log (click to expand)
```
Doctest: restview.restviewhttp.SyntaxHighlightingHTMLTranslator.link_local_files ... ok
parse_address (restview.restviewhttp)
Doctest: restview.restviewhttp.parse_address ... ok

----------------------------------------------------------------------
Ran 74 tests in 0.945s

OK
/nix/store/9rwp7baci8vi57xk6m0dkp66007502dd-python2.7-restview-2.9.1
/nix/store/1cmwav3r809a0l3kq12c8facl2a4pyka-python3.6-restview-2.9.1
```
