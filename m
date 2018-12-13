From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed test with llvm build on aarch64
Date: Thu, 13 Dec 2018 22:57:34 +0000
Message-ID: <51968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51968
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After 3-4 days compiling llvm on my rpi3+, the build ended with a test error. I'll attach 2 pictures for details
![unnamed](https://user-images.githubusercontent.com/6074754/49972695-c39b9080-ff32-11e8-8088-188d12b09344.jpg)
![unnamed 1](https://user-images.githubusercontent.com/6074754/49972699-c5655400-ff32-11e8-84eb-d76bfb54bdad.jpg)

, as I'm running this on my tv without ssh access (so I can't copy paste atm).

### Steps to reproduce

It came as a result of `nix-shell -p emacs` where emscripten is listed as a dependency.

## Technical details

Raspberry pi3+, aarch64, (I plan to edit this for more details)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51968
