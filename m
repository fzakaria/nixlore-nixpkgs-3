From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Wed, 20 May 2020 20:55:16 +0000
Message-ID: <87726.c631721638@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-631721638
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the hashes of all the packages using `buildBazelPackage`.

And I also added a patch to reverse commit https://github.com/bazelbuild/bazel/commit/15d80dc11b5270ce6cc67fd4e9b502dfb0204e3a because it made it hard to replace the python shebang line (the `nix-build . -A bazel.tests` run failed because of this).

BTW, is there an easy way to update the hashes, short of doing it manually?
