From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compiler-rt: fix build on armv7l
Date: Sat, 09 May 2020 19:06:32 +0000
Message-ID: <87419.c626221794@nixpkgs.nixlore.dev>
In-Reply-To: <87419@nixpkgs.nixlore.dev>
References: <87419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87419#issuecomment-626221794
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! We probably should consolidate this with `set(X86 i386 i486 i586 i686)` and try to get it accepted upstream.
