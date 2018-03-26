From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Explicitly account for current limitations of RISC-V kernels
Date: Mon, 26 Mar 2018 17:10:41 +0000
Message-ID: <37803.c376240884@nixpkgs.nixlore.dev>
In-Reply-To: <37803@nixpkgs.nixlore.dev>
References: <37803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37803#issuecomment-376240884
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Hmm I'm a bit confused, this PR both moves stuff out of lib/systems *and* allows negative reasoning in individual packages... `meta.platforms.{include,exclude}` seems isomorphic to `meta.{platforms,__badPlatforms}`, especially since `include` is the default if none are specified.
