From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-bin build fails
Date: Tue, 26 Nov 2019 16:56:26 +0000
Message-ID: <73703.c558722389@nixpkgs.nixlore.dev>
In-Reply-To: <73703@nixpkgs.nixlore.dev>
References: <73703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73703#issuecomment-558722389
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building tensorflow from sources fails for non-sandboxed setups because of its dependency on bazel (https://github.com/NixOS/nixpkgs/issues/66311) so this package is the only way to reliably install tensorflow there.
