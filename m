From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Fri, 21 Jul 2017 10:30:21 +0000
Message-ID: <27522.c316967126@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-316967126
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requiring to always test all reverse dependencies is indeed too extreme. But I think we all agree that `stdenv` requires more testing. The guidelines in the Nixpkgs manual already state what we expect from contributors so I suggest to extend that part instead. 

Hopefully in the future we could have CI again for pull requests. Or simply Hydra jobs for those that make (major) changes since not everyone has access to sufficiently powerful machines to build all reverse dependencies.
