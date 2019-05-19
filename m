From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pytorch build fails with MKL
Date: Sun, 19 May 2019 23:07:28 +0000
Message-ID: <61728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61728
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to build pytorch on NixOS unstable with MKL, I get this error: https://github.com/pytorch/pytorch/issues/14152

Perhaps we should package MKL-DNN separately? https://github.com/pytorch/pytorch/issues/18365

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61728
