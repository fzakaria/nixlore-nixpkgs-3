From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building with bazel
Date: Sun, 19 Mar 2017 17:16:09 +0000
Message-ID: <24063.c287631602@nixpkgs.nixlore.dev>
In-Reply-To: <24063@nixpkgs.nixlore.dev>
References: <24063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24063#issuecomment-287631602
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been bitten by this before, is there a reason to not propagate `ar` in the cc-wrapper [like we do `as`](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/build-support/cc-wrapper/default.nix#L160)?
