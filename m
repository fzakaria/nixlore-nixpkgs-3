From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 15:10:09 +0000
Message-ID: <44359.c409961153@nixpkgs.nixlore.dev>
In-Reply-To: <44359@nixpkgs.nixlore.dev>
References: <44359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44359#issuecomment-409961153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44359&attempt_id=06b443ea-1cc5-4b0f-9480-263164a66a1f)

Attempted: python34, python35, python35.pkgs.pytest

Partial log (click to expand)
```
  Metafunc.addcall is deprecated and scheduled to be removed in pytest 4.0.
  Please use Metafunc.parametrize instead.
  Metafunc.addcall is deprecated and scheduled to be removed in pytest 4.0.
  Please use Metafunc.parametrize instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 1934 passed, 87 skipped, 13 xfailed, 28 warnings in 707.72 seconds ======
/nix/store/k3mqbqafw6kpgp6hzrih1bdd2wqkq7hq-python3-3.4.9
/nix/store/q34pfd050k1q99kd54480fdgrc03bw5y-python3-3.5.6
/nix/store/yq9f7rfmqk3hqjp8lapvpxknwkxwlghp-python3.5-pytest-3.4.0
```
