From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc8.4: build statically on prebuilt iOS
Date: Thu, 14 Jun 2018 21:32:41 +0000
Message-ID: <42050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42050
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we run into issues in stage 1 with libffi.dylib unable to be
built. It is probably a similar case to the prebuilt Android.

/cc @ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42050
base-commit: 8e09a4b8812ad7860df10e1a2e41e8aee6f187b3
