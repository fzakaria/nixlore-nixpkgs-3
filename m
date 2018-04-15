From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Sun, 15 Apr 2018 06:01:00 +0000
Message-ID: <38722.c381382459@nixpkgs.nixlore.dev>
In-Reply-To: <38722@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#issuecomment-381382459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38722&attempt_id=d90e24bf-3914-40c2-a135-da1f0bea6906)

Attempted: python2.pkgs.python-docx, python3.pkgs.python-docx

Partial log (click to expand)
```

=============================== warnings summary ===============================
tests/styles/test_styles.py::DescribeStyles::()::it_can_get_a_style_by_id[getitem_id_fixture0]
  /build/python-docx-0.8.6/docx/styles/styles.py:54: UserWarning: style lookup by style_id is deprecated. Use style name as key instead.
    warn(msg, UserWarning)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
=================== 1354 passed, 1 warnings in 38.85 seconds ===================
/nix/store/aiphsx26j5xzg5r4v83xld7np6qpj65k-python2.7-python-docx-0.8.6
/nix/store/i3nr5wlvyzzbpq7i7fz53wn24fjpxxbg-python3.6-python-docx-0.8.6
```
