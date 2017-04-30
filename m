From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Sun, 30 Apr 2017 20:27:47 +0000
Message-ID: <23971.c298254944@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#issuecomment-298254944
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `runCommand` function that takes three arguments (name, attributes to pass to `mkDerivation` —  most will become environment variables by default, and the command to run). It doesn't do anything by default, so it is used when you want just to concatenate two files into the output file or something like that.
