From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: fix build with llvm 5.0.2 [18.03]
Date: Mon, 21 May 2018 15:43:34 +0000
Message-ID: <40672.c390693699@nixpkgs.nixlore.dev>
In-Reply-To: <40672@nixpkgs.nixlore.dev>
References: <40672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40672#issuecomment-390693699
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experiments, migrating to CMake looks possible but I'm not sure how that would affect the different backends and related packages, and I don't know how to test everything. 
So I'll merge this more conservative fix for 18.03 now.

For 18.09, I'd like to ask maintainers @magnetophon @pmahoney to look into using CMake.
