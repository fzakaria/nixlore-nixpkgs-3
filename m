From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lean can't be built on i686
Date: Sun, 17 Nov 2019 01:02:43 +0000
Message-ID: <73493.c554690341@nixpkgs.nixlore.dev>
In-Reply-To: <73493@nixpkgs.nixlore.dev>
References: <73493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73493#issuecomment-554690341
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so it #36947 after all! `libgcc_s.so` in glibc is in path before gcc's and it's still broken.
