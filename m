From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx[abi]: use clang-override stdenv to build
Date: Mon, 23 Mar 2015 15:30:11 +0000
Message-ID: <6942.c85050387@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942#issuecomment-85050387
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stdenv in llvmPackages is somehow incomplete, it lacks `make` and `install_name_tool`, and probably other things too. I have no clue why that is though..
