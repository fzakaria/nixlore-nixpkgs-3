From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasview: fix build
Date: Sun, 13 May 2018 14:27:32 +0000
Message-ID: <40433.c388630923@nixpkgs.nixlore.dev>
In-Reply-To: <40433@nixpkgs.nixlore.dev>
References: <40433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40433#issuecomment-388630923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40433&attempt_id=d36a7174-b40c-439f-8fe5-399f5b931311)

Attempted: sasview

Partial log (click to expand)
```
test/sasinvariant/test/utest_data_handling.py ......................     [ 91%]
test/sasinvariant/test/utest_use_cases.py ...............                [100%]

=============================== warnings summary ===============================
test/sasdataloader/test/utest_generic_file_reader_class.py::TestFileReader
  cannot collect test class 'TestFileReader' because it has a __init__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
==================== 170 passed, 1 warnings in 8.07 seconds ====================
/nix/store/b3glnyirlpclaakla2282y09lpkmr39i-sasview-unstable-2018-05-05
```
