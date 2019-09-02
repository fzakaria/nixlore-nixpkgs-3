From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Mon, 02 Sep 2019 09:52:28 +0000
Message-ID: <66723.c527084131@nixpkgs.nixlore.dev>
In-Reply-To: <66723@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#issuecomment-527084131
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build has lots of instances of this error:

> ERROR: /private/tmp/nix-build-bazel-test-cpp.drv-1/wd/BUILD:1:1: Target '//:ProjectRunner' depends on toolchain '@local_config_cc//:cc-compiler-darwin', which cannot be found: error loading package '@local_config_cc//': Unable to find package for @rules_cc//cc:defs.bzl: The repository '@rules_cc' could not be resolved.'
