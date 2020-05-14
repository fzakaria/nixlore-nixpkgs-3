From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Thu, 14 May 2020 18:40:21 +0000
Message-ID: <87726.c628817779@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-628817779
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably why you're getting this failure:
```
error: build of '/nix/store/h4pv5mg2qif45075qc06iaqv5ib07r38-bazel-watcher-0.13.0.drv', '/nix/store/k63r46x8vz7nf58m009im1r1d4mmffa6-bazel-test-shebangs.drv' failed
```
