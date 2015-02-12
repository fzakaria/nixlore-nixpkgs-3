From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: khard
Date: Thu, 12 Feb 2015 16:38:22 +0000
Message-ID: <6314.c74103689@nixpkgs.nixlore.dev>
In-Reply-To: <6314@nixpkgs.nixlore.dev>
References: <6314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6314#issuecomment-74103689
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you don't pass it as an argument.

Change `{ fetchurl, pythonPackages }:` into `{ stdenv, fetchurl, pythonPackages }:`
