From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dendropy: fix build
Date: Sun, 16 Sep 2018 16:01:22 +0000
Message-ID: <46745.c421787664@nixpkgs.nixlore.dev>
In-Reply-To: <46745@nixpkgs.nixlore.dev>
References: <46745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46745#issuecomment-421787664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46745&attempt_id=db40a724-3edf-4d72-b25c-e5024f48d970)

Attempted: python27Packages.dendropy, python36Packages.dendropy

Partial log (click to expand)
```
tests/test_tree_summarization_and_consensus.py .......                   [100%]

=============================== warnings summary ===============================
tests/test_datamodel_annotations.py::TestObject
  cannot collect test class 'TestObject' because it has a __init__ constructor

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========== 838 passed, 17 deselected, 1 warnings in 455.10 seconds ============
/nix/store/5w8kvbrswcf1xc8al6sx49vfp9cb3n2n-python2.7-DendroPy-4.4.0
/nix/store/vygm36cf7zbsrdqqfqr6yc12d97k1hbg-python3.6-DendroPy-4.4.0
```
