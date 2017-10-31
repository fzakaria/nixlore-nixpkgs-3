From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include Tensorflow C++ Artifacts
Date: Tue, 31 Oct 2017 17:29:40 +0000
Message-ID: <31046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31046
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we build Tensorflow from source it would be nice to package up the C++ headers and shared objects as well. These are built from the `//tensorflow:libtensorflow_cc.so` Bazel target.

@abbradar since the current derivation is Python-centric I'm curious how you think we should proceed. Do you think these artifacts should come from a separate derivation with the common bits factored out?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31046
