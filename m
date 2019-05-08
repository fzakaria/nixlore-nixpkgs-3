From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: llvm 7 fails to build on `staging-next`
Date: Wed, 08 May 2019 02:57:31 +0000
Message-ID: <56245.c490327967@nixpkgs.nixlore.dev>
In-Reply-To: <56245@nixpkgs.nixlore.dev>
References: <56245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56245#issuecomment-490327967
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can probably be worked around by setting `enablePFM` to `false` in `llvm.nix`, which would likely disable the `llvm-exegesis` tool.
