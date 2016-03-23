From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens-4.12.3 broken using ghc-7.10.3
Date: Wed, 23 Mar 2016 17:22:00 +0000
Message-ID: <14162.c200449805@nixpkgs.nixlore.dev>
In-Reply-To: <14162@nixpkgs.nixlore.dev>
References: <14162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14162#issuecomment-200449805
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, shouldn't it have compiled at some point? And if, what changed? Shouldn't it then make assertions about required dependencies and versions? I mean, lens is a package in the official nixpkgs tree. And I am using no weird (meaning none) overrides but the current default versions for the haskell compiler and tools. Why should I not expect it to build correctly? And why should I not raise an issue about it if it starts failing to build?
