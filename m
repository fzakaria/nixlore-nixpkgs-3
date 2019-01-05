From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix cross-compilation
Date: Sat, 05 Jan 2019 23:19:26 +0000
Message-ID: <53450.c451700658@nixpkgs.nixlore.dev>
In-Reply-To: <53450@nixpkgs.nixlore.dev>
References: <53450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53450#issuecomment-451700658
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need ```"FC=${stdenv.cc.targetPrefix}gfortran"```  to get the cross gfortran.
