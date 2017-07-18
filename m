From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Tue, 18 Jul 2017 17:35:23 +0000
Message-ID: <27106.c316138931@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-316138931
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've rebased and tested the build of `Faker` and `dkimpy`

It also looks like `nox-review` just started working for me!! Now the build of `neutron` is failing (but it's also failing for me on master). It fails with a similar error to the travis build, both complaining about `argparse`.
