From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go 1.12 -> 1.13
Date: Wed, 04 Sep 2019 15:22:52 +0000
Message-ID: <68101.c527951051@nixpkgs.nixlore.dev>
In-Reply-To: <68101@nixpkgs.nixlore.dev>
References: <68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68101#issuecomment-527951051
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on getting this update in this morning but I have a build failure that I haven't had time to look into yet.

I suggest we incorporate some of the stylistic changes (namely the `skipTest` function), the SSL patch and the changelog entry from my branch: https://github.com/adisbladis/nixpkgs/tree/go_1_13.

edit: My build failure seems hardware dependent. I cannot reproduce it on my Intel i7-7500U based laptop but can on the AMD Epyc 7401p I attempted the build on first. :S
