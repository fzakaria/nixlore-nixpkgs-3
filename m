From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 2.0.0 -> 2.1.0
Date: Sat, 22 Feb 2020 00:55:46 +0000
Message-ID: <80739.c589896936@nixpkgs.nixlore.dev>
In-Reply-To: <80739@nixpkgs.nixlore.dev>
References: <80739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80739#issuecomment-589896936
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the current implementation of the script on master, it doesn't enforce that naming convention for the binary, it still supports calling it `bazel-real` as well: https://github.com/bazelbuild/bazel/blob/59d7864b3a39008e6b4d1447abcdc59cd9906e88/scripts/packages/bazel.sh

In that case the `.bazelversion` becomes a check that makes sure the version you're running matches it.
