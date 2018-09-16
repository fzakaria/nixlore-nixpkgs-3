From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dendropy: fix build
Date: Sun, 16 Sep 2018 15:52:00 +0000
Message-ID: <46745.c421786326@nixpkgs.nixlore.dev>
In-Reply-To: <46745@nixpkgs.nixlore.dev>
References: <46745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46745#issuecomment-421786326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46745&attempt_id=43b988de-085c-4825-b24f-e0f005a9a38e)

Attempted: python27Packages.dendropy, python36Packages.dendropy

Partial log (click to expand)
```
tests/test_tree_summarization_and_consensus.py .......                   [100%]

=============================== warnings summary ===============================
tests/test_datamodel_annotations.py::TestObject
  cannot collect test class 'TestObject' because it has a __init__ constructor

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========== 838 passed, 17 deselected, 1 warnings in 374.12 seconds ============
/nix/store/jfksnzcjmndz0qbldp8wiwv6f6apvwzq-python2.7-DendroPy-4.4.0
/nix/store/3hivk9wnc79c1fsp16zay73j9cc5cx7d-python3.6-DendroPy-4.4.0
```
