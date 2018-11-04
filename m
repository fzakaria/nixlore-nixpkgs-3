From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build bazel-deps
Date: Sun, 04 Nov 2018 10:31:57 +0000
Message-ID: <49640.c435658289@nixpkgs.nixlore.dev>
In-Reply-To: <49640@nixpkgs.nixlore.dev>
References: <49640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49640#issuecomment-435658289
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, seems like I broke it when I updated `bazel`, I guess something changed with how `bazel fetch` works. The new version of `bazel-deps` has dependencies declared in a way that interacts correctly with `bazel fetch` in the current version of `bazel`, so I updated it: #49738.
