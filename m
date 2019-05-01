From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.5 -> 0.3.6
Date: Wed, 01 May 2019 18:39:57 +0000
Message-ID: <60573.c488372535@nixpkgs.nixlore.dev>
In-Reply-To: <60573@nixpkgs.nixlore.dev>
References: <60573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60573#issuecomment-488372535
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Let's leave the AVX512 in for now. How the new version runs with and without the patch.
@GrahamcOfBorg build scalapack
@GrahamcOfBorg build python37.numpy
