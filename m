From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-core: modernize
Date: Thu, 17 Dec 2026 15:31:15 +0000
Message-ID: <571991.c7811046421@nixpkgs.nixlore.dev>
In-Reply-To: <571991@nixpkgs.nixlore.dev>
References: <571991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571991#issuecomment-7811046421
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the actual attrpath? It looks like it should be `something.rocm-cmake` (not `rocm-core`), but it also causes zero rebuilds. Is the top-level `rocmPackages_10` gone or something?
