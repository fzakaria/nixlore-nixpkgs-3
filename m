From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: introduce --no-merge-sources
Date: Tue, 23 Oct 2018 22:39:57 +0000
Message-ID: <48274.c432447428@nixpkgs.nixlore.dev>
In-Reply-To: <48274@nixpkgs.nixlore.dev>
References: <48274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48274#issuecomment-432447428
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using this to build a project with duplicate dependencies (relibc), but after trying to build the vendored dependencies, the actual output directory doesn't exist.
