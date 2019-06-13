From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers: containers/*/var/empty not removable, even by root
Date: Thu, 13 Jun 2019 20:47:35 +0000
Message-ID: <63028.c501872824@nixpkgs.nixlore.dev>
In-Reply-To: <63028@nixpkgs.nixlore.dev>
References: <63028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63028#issuecomment-501872824
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth good idea!

https://github.com/NixOS/nixpkgs/commit/3877ec5b2ff7436f4962ac0fe3200833cf78cb8b#commitcomment-19100105

So @domenkozar is to blame. And this issue also came up there, but was never solved.
