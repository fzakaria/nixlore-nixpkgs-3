From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Sun, 06 Dec 2026 17:58:45 +0000
Message-ID: <595660.rc4818035685@nixpkgs.nixlore.dev>
In-Reply-To: <595660.patch.19d995c069db@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.patch.19d995c069db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4818035685
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206175845.9b67AL2K-dhvJxOmYaLgH0HdS9uLdaKrjtV1rIRnVFc@z>

> diff --git a/pkgs/build-support/fetchgit/deterministic-git b/pkgs/build-support/fetchgit/deterministic-git

[A GitHub-wide code search with the keyword `deterministic-git`](https://github.com/search?q=deterministic-git&type=code) reveals some out-of-tree usage of this deterministic-git script. While most of them are from out-dated Nixpkgs forks and are not interesting, there are some non-trivial usage, such as @maximoffua's project [flutter.nix](https://github.com/maximoffua/flutter.nix):

https://github.com/m9tdev/nixpkgs/blob/65e8c067f8da70005d024f7ceb7673d6c7c72b2f/pkgs/build-support/flutter/default.nix#L69-L70
