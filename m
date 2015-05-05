From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documenting Nix attributes in source files
Date: Tue, 05 May 2015 10:38:33 +0000
Message-ID: <7692.c99029218@nixpkgs.nixlore.dev>
In-Reply-To: <7692@nixpkgs.nixlore.dev>
References: <7692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7692#issuecomment-99029218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think it would be a nice to have a generated reference for nixpkgs functions. In many places there is already a good description before the function, only it's often not very easy to find out where a function is defined.

I feel people will be much more inclined to keep **short** comments up to date than to meddle with docs in external files. Functional programming style is much about creating many small composable functions, and we can't expect everyone to know all of them by heart. (Example: I find haddock+hayoo a very useful reference whenever doing something in haskell.)

It shouldn't be too hard to take an existing tool (e.g. doxygen) and add some basic support for *.nix files, maybe even using parser spec files from nix.
