From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-Data-Dumper: 2.154 -> 2.161 + build fix
Date: Mon, 11 Sep 2017 16:10:56 +0000
Message-ID: <29237.c328578878@nixpkgs.nixlore.dev>
In-Reply-To: <29237@nixpkgs.nixlore.dev>
References: <29237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29237#issuecomment-328578878
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased into master in dcdbe960f8d6852599e01e46f0467ef7546aa39e. Thanks! Note, I had a look in the package and saw that it uses the Perl license so I amended the commit to have the correct license. Unfortunately Perl developers quite often skip inserting the right license and dependencies in the meta data and then `nix-generate-from-cpan` will produce subpar results :-(
