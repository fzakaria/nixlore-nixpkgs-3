From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.4.0 -> 0.5.3
Date: Fri, 04 May 2018 19:27:06 +0000
Message-ID: <39931.c386708591@nixpkgs.nixlore.dev>
In-Reply-To: <39931@nixpkgs.nixlore.dev>
References: <39931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39931#issuecomment-386708591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39931&attempt_id=f3fcc559-fd69-4c7b-a82a-468bb26563ea)

Attempted: python2.pkgs.supervise_api, python3.pkgs.supervise_api

Partial log (click to expand)
```
test_relpath (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_setsid (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_setsid_and_nohup (supervise_api.tests.test_supervise.TestSupervise) ... ok

----------------------------------------------------------------------
Ran 18 tests in 0.112s

OK
/nix/store/4cqzx3m3d57sa9qq7x18zn2l5xxi4248-python2.7-supervise_api-0.5.3
/nix/store/6dy1k4nnwkc36blj57mg65msj2hk0k85-python3.6-supervise_api-0.5.3
```
