From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dendropy: fix build
Date: Sun, 16 Sep 2018 16:30:41 +0000
Message-ID: <46745.c421791912@nixpkgs.nixlore.dev>
In-Reply-To: <46745@nixpkgs.nixlore.dev>
References: <46745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46745#issuecomment-421791912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46745&attempt_id=fbe893c9-ef46-405d-82b5-08869e429718)

Attempted: python27Packages.dendropy, python36Packages.dendropy

Partial log (click to expand)
```
tests/test_tree_summarization_and_consensus.py .......                   [100%]

=============================== warnings summary ===============================
tests/test_datamodel_annotations.py::TestObject
  cannot collect test class 'TestObject' because it has a __init__ constructor

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========== 838 passed, 17 deselected, 1 warnings in 2678.65 seconds ===========
/nix/store/fqybppw03w0jahpkxb76mlisk8haisrr-python2.7-DendroPy-4.4.0
/nix/store/8n4sjx3c3ja70pqj3vnlr2y7z265d7vd-python3.6-DendroPy-4.4.0
```
