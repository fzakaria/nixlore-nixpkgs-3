From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssh: drop DSA support, fixes #33381
Date: Tue, 13 Mar 2018 21:43:14 +0000
Message-ID: <36937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36937
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DSA is predictable when nonce is not random, and support usually is only restricted to 1024 bits. 

See 401782cb678d2e28c0f7f2d40c6421624f410148 and a7b7ac8bfb948f05c8956f8de23d806fb7686438. Resolves #33381.

/cc @edolstra @yorickvP @aneeshusa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36937
base-commit: ba816ee08721d0c2f5f7e6652091bed085ac7687
