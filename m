From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Fri, 14 Sep 2018 04:29:27 +0000
Message-ID: <46583.c421227617@nixpkgs.nixlore.dev>
In-Reply-To: <46583@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#issuecomment-421227617
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa I have applied all the changes that you requested. 
  
 - moved to `science/chemistry`
 - only single variable `mpi ? null` is used
 - shebang configure is used

Additionally if you could test that siesta-mpi works that would be great. My pull request for `scalapack` already went through so I rebased and added scalapack to allow siesta in parallel.
