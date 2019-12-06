From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netboot: docs: building netboot should specify an arch
Date: Fri, 06 Dec 2019 19:54:22 +0000
Message-ID: <75116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75116
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
The command currently listed in the documentation does not work. It tries to build all architectures and fails on aarch64-linux.

###### Things done

- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75116
base-commit: 42d815d1026e57f7e6f178de5a280c14f7aba1a5
