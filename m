From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: add withLLVM
Date: Mon, 09 Mar 2015 19:19:38 +0000
Message-ID: <6713.c77922884@nixpkgs.nixlore.dev>
In-Reply-To: <6713@nixpkgs.nixlore.dev>
References: <6713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6713#issuecomment-77922884
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point! How about this version, then? It also cleans up several overrides. Note that this sets particular LLVM version corresponding to compiler for all package set, but I think that it's the right thing to do.
