From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Bazel on macOS
Date: Mon, 27 Nov 2017 21:23:33 +0000
Message-ID: <32080.c347332672@nixpkgs.nixlore.dev>
In-Reply-To: <32080@nixpkgs.nixlore.dev>
References: <32080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32080#issuecomment-347332672
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regrettably, I'm tied to Bazel because of TensorFlow. Furthermore, I'm calling TF from C++ (already a use case poorly supported upstream), for which none of upstream's binary distributions are suitable given my hardware, so I must build TF from source. It's only due to Nix that deploying this monstrosity works at all. A while ago there were a few community supported alternative build systems for TF, but they've all diverged too much for my use case. A working Bazel derivation on macOS would allow my colleagues to build our application and run tests locally without a virtual machine.

It is indeed a shame that the "state of the art" in machine learning is in such a pitiful state.
