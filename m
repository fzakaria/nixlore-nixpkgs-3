From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 29 Dec 2015 02:17:57 +0000
Message-ID: <11798.c167700731@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167700731
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misunderstood the suggestion to look at`nix-store -q` output. Without this PR, `bootstrap-tools` is still in the `nix-store -q --tree` output for things like `bash`, so I don't know what to look at for the build that errors out. I've pasted the tree [here](http://lpaste.net/147978), so if anyone can identify the problem, please share. All I know how to do is twiddle things and rebuild, which takes a long time.
