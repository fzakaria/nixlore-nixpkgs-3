From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:57:45 +0000
Message-ID: <44359.c409956662@nixpkgs.nixlore.dev>
In-Reply-To: <44359@nixpkgs.nixlore.dev>
References: <44359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44359#issuecomment-409956662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44359&attempt_id=54a4af5e-2150-4616-9264-3a681758fb17)

Attempted: python34, python35, python35.pkgs.pytest

Partial log (click to expand)
```
  Metafunc.addcall is deprecated and scheduled to be removed in pytest 4.0.
  Please use Metafunc.parametrize instead.
  Metafunc.addcall is deprecated and scheduled to be removed in pytest 4.0.
  Please use Metafunc.parametrize instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 1934 passed, 87 skipped, 13 xfailed, 28 warnings in 116.35 seconds ======
/nix/store/0566d957c55dz1r9zr75y3sbnxm6m2kq-python3-3.4.9
/nix/store/l6d1x45wmg8f74r6xz4403nk3fj93cm7-python3-3.5.6
/nix/store/y11q9qk4qai9nki65lhyfzd1g13sf01g-python3.5-pytest-3.4.0
```
