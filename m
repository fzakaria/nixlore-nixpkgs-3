From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Wed, 12 Aug 2015 15:59:28 +0000
Message-ID: <6557.c130355171@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-130355171
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 the difference between Oracle JDK vs OpenJDK from version 7 onwards is that Oracle contains a few fonts. 
See: 
https://technfun.wordpress.com/2013/01/18/last-difference-openjdk-oracle-jdk/

Even Oracle announced that OpenJDK is the reference implementation. See https://blogs.oracle.com/henrik/entry/moving_to_openjdk_as_the
