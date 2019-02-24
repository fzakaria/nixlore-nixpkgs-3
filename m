From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 22:58:28 +0000
Message-ID: <56227.c466826948@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466826948
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking back to my Gentoo days, a large portion of the appeal of USE flags to me were as an approximation of a module/interface/typeclass system. For example, different BLAS libraries, which offer the exact same API, but are optimised in different ways; alternatively, different compilers such as gcc vs clang.

How much support is there in Nix (the language) for *typed* interfaces? If it were a language feature, it seems like it could be gradually rolled out as packages are updated, using interfaces if they want to, but being unaffected if they don't?
