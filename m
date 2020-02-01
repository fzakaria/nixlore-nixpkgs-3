From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow: command line flags not recognized by Bazel 2.0
Date: Sat, 01 Feb 2020 21:11:50 +0000
Message-ID: <77771.c581069698@nixpkgs.nixlore.dev>
In-Reply-To: <77771@nixpkgs.nixlore.dev>
References: <77771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77771#issuecomment-581069698
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I attempted to simply remove the flag `--incompatible_use_native_patch=false` I received the following error in the middle of the build:

```
ERROR: Evaluation of query "deps((//tensorflow/tools/pip_package:build_pip_package union //tensorflow/tools/lib_package:libtensorflow))" failed: errors were encountered while computing transitive closure
```
