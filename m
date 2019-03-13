From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Darwin support for ccls
Date: Wed, 13 Mar 2019 13:00:12 +0000
Message-ID: <56673.c472411790@nixpkgs.nixlore.dev>
In-Reply-To: <56673@nixpkgs.nixlore.dev>
References: <56673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56673#issuecomment-472411790
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like PR #56645 changed something with llvmPackages. On macOS llvmPackages_latest doesn't provide the latest LLVM anymore. Version 5 is used instead, and ccls requires a newer version.

This is exactly the behaviour which I observed. For me this also applies to packages like `cmake`, which is annoying when you require a newer toolchain.
