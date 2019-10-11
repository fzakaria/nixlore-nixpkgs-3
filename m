From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.29.0 -> 1.0.0
Date: Fri, 11 Oct 2019 12:29:29 +0000
Message-ID: <69252.c541044075@nixpkgs.nixlore.dev>
In-Reply-To: <69252@nixpkgs.nixlore.dev>
References: <69252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69252#issuecomment-541044075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/bazelbuild/bazel/issues/9993 about using `BAZEL_USE_CPP_ONLY_TOOLCHAIN` to build bazel itself, so we might get rid of patching these `xcrun` paths in the future.
