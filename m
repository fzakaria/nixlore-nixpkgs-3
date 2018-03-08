From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-release: 0.6.2 -> 0.7.2
Date: Thu, 08 Mar 2018 17:42:27 +0000
Message-ID: <36543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36543
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2/bin/github-release -h` got 0 exit code
- ran `/nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2/bin/github-release --help` got 0 exit code
- ran `/nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2/bin/github-release --version` and found version 0.7.2
- found 0.7.2 with grep in /nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2
- found 0.7.2 in filename of file in /nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2

cc @ardumont

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36543
base-commit: ce5a76274d9d74b42e7db107d90c9621e65d7467
