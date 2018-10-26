From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Fri, 26 Oct 2018 23:54:39 +0000
Message-ID: <49046.c433572000@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-433572000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=25943c3c-590d-46a9-9437-7e81d0d6fa46)

Attempted: python27Packages.ColanderAlchemy, python27Packages.colander, python27Packages.deform, python36Packages.ColanderAlchemy, python36Packages.colander, python36Packages.deform

Partial log (click to expand)
```
test_ctor_buttons_notstrings (deform.tests.test_form.TestForm) ... ok
test_ctor_buttons_strings (deform.tests.test_form.TestForm) ... ok
test_ctor_passes_unknown_kwargs (deform.tests.test_form.TestForm) ... ok
test_issue_54 (deform.tests.test_form.TestIssues) ... ok
test_issue_71 (deform.tests.test_form.TestIssues) ... ok

----------------------------------------------------------------------
Ran 387 tests in 2.696s

OK
```
