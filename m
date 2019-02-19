From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Tue, 19 Feb 2019 16:42:37 +0000
Message-ID: <56033.r205323994@nixpkgs.nixlore.dev>
In-Reply-To: <56033@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#pullrequestreview-205323994
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given that bazel-deps is both broken for Linux on master and 18.09, I think it's safe to merge this as an incremental improvement. If anyone wants a working Linux build they will have to do it themselves.

Reviewed-by: ghost <ghost@users.noreply.github.com>
