From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Sun, 06 Dec 2026 14:04:27 +0000
Message-ID: <598316.c7458683354@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7458683354
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206140427.d3vfC11TZkYs3jGLouuLYYWCZTPEWnFdGLx36egmZ3U@z>

I fixed the eval error and added the Wine maintainers as maintainers (under the reasoning the llvm-mingw package was previously part of Wine and has been refactored into a top-level package).
