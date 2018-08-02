From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:59:17 +0000
Message-ID: <44359.c409957203@nixpkgs.nixlore.dev>
In-Reply-To: <44359@nixpkgs.nixlore.dev>
References: <44359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44359#issuecomment-409957203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44359&attempt_id=5a0a8e5a-f002-4577-973e-bbe01adbba57)

Attempted: python34, python35, python35.pkgs.pytest

Partial log (click to expand)
```
  Metafunc.addcall is deprecated and scheduled to be removed in pytest 4.0.
  Please use Metafunc.parametrize instead.
  Metafunc.addcall is deprecated and scheduled to be removed in pytest 4.0.
  Please use Metafunc.parametrize instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 1934 passed, 87 skipped, 13 xfailed, 28 warnings in 146.01 seconds ======
/nix/store/gqk996vj0a14n4brqs8b83ciy2v2gy5p-python3-3.4.9
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6
/nix/store/fzfzq1lxxz5f0hrniyv1s987lvpbhf80-python3.5-pytest-3.4.0
```
