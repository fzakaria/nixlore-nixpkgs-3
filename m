From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Sun, 15 Apr 2018 06:00:15 +0000
Message-ID: <38722.c381382434@nixpkgs.nixlore.dev>
In-Reply-To: <38722@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#issuecomment-381382434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38722&attempt_id=5a616a60-5f09-4ca1-91e5-83a685d5d16c)

Attempted: python2.pkgs.python-docx, python3.pkgs.python-docx

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/styles/test_styles.py::DescribeStyles::()::it_can_get_a_style_by_id[getitem_id_fixture0]
  /build/python-docx-0.8.6/docx/styles/styles.py:54: UserWarning: style lookup by style_id is deprecated. Use style name as key instead.
    warn(msg, UserWarning)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
=================== 1354 passed, 1 warnings in 5.45 seconds ====================
/nix/store/k2prjffaa6kggi2sskgncy1l059pwi9x-python2.7-python-docx-0.8.6
/nix/store/dnqkqpmz84zws4ysb1fw7ja86lspbdj9-python3.6-python-docx-0.8.6
```
