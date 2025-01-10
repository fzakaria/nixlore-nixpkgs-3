From: "josheppinette" <josheppinette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Listing clang before or after clang-tools in buildInputs results in a different clangd version.
Date: Fri, 10 Jan 2025 09:04:54 +0000
Message-ID: <76486.c2582115699@nixpkgs.nixlore.dev>
In-Reply-To: <76486@nixpkgs.nixlore.dev>
References: <76486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76486#issuecomment-2582115699
X-GitHub-Login: josheppinette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into an issue with having to reorder clang/clang-tools to resolve a `error: 'iostream' file not found` error from clang-tidy.

The issue is perfectly described in this blog post: https://blog.kotatsu.dev/posts/2024-04-10-nixpkgs-clangd-missing-headers/.
