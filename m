From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 17:54:03 +0000
Message-ID: <7899.c103613725@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103613725
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel good point. I'll try to get gfortran to build. @gridaphobe I'll ask them. 

Parenthetically, I feel pretty strongly that anything not explicitly related to the Darwin purity stuff (e.g. treatment of the Apple SDK) should not be siloed in `pure-darwin`. Something as fundamental as having a working gfortran should probably be in `master` if at all possible.
