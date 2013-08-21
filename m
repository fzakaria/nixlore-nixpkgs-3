From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblapack (and other packages) fails to build with cmake 2.8.11.2
Date: Wed, 21 Aug 2013 15:43:02 +0000
Message-ID: <762.c23026724@nixpkgs.nixlore.dev>
In-Reply-To: <762@nixpkgs.nixlore.dev>
References: <762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/762#issuecomment-23026724
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by the CMake developers on the official git repository, it will be available in the next CMake version.
A fix for the current CMake version (2.8.11.2) has been added to the stdenv-updates branch.
