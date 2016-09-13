From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Tue, 13 Sep 2016 13:09:32 +0000
Message-ID: <18558.c246675504@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-246675504
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the working https://github.com/NixOS/nixpkgs/commit/55120ac4cb6ee9c051006508390c48649301e6db has  `ld-2.26.20160125` while the failing `release-16.09` and `master` have `ld-2.27`. Not sure if that's causing the build failure.
