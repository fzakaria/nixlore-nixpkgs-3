From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Tue, 11 Oct 2016 23:49:44 +0000
Message-ID: <14404.c253080198@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-253080198
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 What do you think about the name of `vulkan-loader` vs the `extra-libraries: vulkan` used in your haskell vulkan package.  The latter results in `librarySystemDepends = [ vulkan ];` in haskell-modules.nix, or if you use cabal2nix.  I suppose it could be aliased in all-packages.nix, or just renamed?
