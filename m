From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrap CUDA without modifying binary
Date: Wed, 25 Dec 2019 19:01:04 +0000
Message-ID: <76512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76512
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Right now we modify the CUDA binaries, which precludes redistribution. Instead, we should wrap without modifying per https://discourse.nixos.org/t/improving-nixos-data-science-infrastructure-ci-for-mkl-cuda/5074/9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76512
