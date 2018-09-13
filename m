From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Thu, 13 Sep 2018 09:26:06 +0000
Message-ID: <46488.c420943000@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420943000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=c3743689-793f-4eb1-9805-d39e40570e5c)

Attempted: python27Packages.restview, python36Packages.restview

Partial log (click to expand)
```
Doctest: restview.restviewhttp.SyntaxHighlightingHTMLTranslator.link_local_files ... ok
parse_address (restview.restviewhttp)
Doctest: restview.restviewhttp.parse_address ... ok

----------------------------------------------------------------------
Ran 74 tests in 0.207s

OK
/nix/store/0qmiar8640b3ri7x4483hkimkn4fzvi9-python2.7-restview-2.9.1
/nix/store/3s9n90zbvlrqff4x0f84s02r10kl7n85-python3.6-restview-2.9.1
```
