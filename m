From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib{std,}c++: Fix setup hooks for cross
Date: Thu, 03 May 2018 22:42:10 +0000
Message-ID: <39947.c386458667@nixpkgs.nixlore.dev>
In-Reply-To: <39947@nixpkgs.nixlore.dev>
References: <39947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39947#issuecomment-386458667
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Yes indeed! I already want to factor out common bits in `*-wrapper` so I can write a `pkgconfig-wrapper` without hating myself. [Then we can use that from the other two `*-wrapper`s and get rid of `NIX_CXXSTDLIB*` altogether. Yay!]
