From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptSSLeay: 0.72 -> 0.73_06
Date: Wed, 18 Mar 2020 04:26:52 +0000
Message-ID: <82644.c600418447@nixpkgs.nixlore.dev>
In-Reply-To: <82644@nixpkgs.nixlore.dev>
References: <82644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82644#issuecomment-600418447
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffLabonte I'm aware of `rt` error, I want to say it's out of scope for this pull request. `rt` doesn't even have a dependency on `CryptSSLeay` in its current version, this is a leftover from an older version, see https://github.com/bestpractical/rt/commit/c567d147a9e5ebc4045c5e4c009094db1069529b.
