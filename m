From: "tarigo" <tarigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protobuf: 3.5.1.1 -> 3.6.1, grpc: 1.10.1 -> 1.15.0
Date: Mon, 24 Sep 2018 16:33:32 +0000
Message-ID: <47184.c424039767@nixpkgs.nixlore.dev>
In-Reply-To: <47184@nixpkgs.nixlore.dev>
References: <47184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47184#issuecomment-424039767
X-GitHub-Login: tarigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a side note:  
running `nox-review` for this PR with resources I have (harware&time) is not possible because:
1). It takes ages and ages to recompile all dependencies on my laptop.
2). Some of dependencies are broken for other reasons (not this particular change). For example chromiumDev build fails to apply patch.
3). `nox-review -k`  does not work due to bug in review script.

Probably we can come up with some reasonable amount of dependencies to build and test or some test for `nixpkgs/pkgs/test`, sufficient enough to verify further updates of protobuf library.  I would be glad to help.
