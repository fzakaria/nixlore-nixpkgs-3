From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle dist - Failed to load native library 'libnative-platform.so' for Linux amd64
Date: Thu, 08 Feb 2018 12:25:22 +0000
Message-ID: <34707.c364096438@nixpkgs.nixlore.dev>
In-Reply-To: <34707@nixpkgs.nixlore.dev>
References: <34707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34707#issuecomment-364096438
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that I am using Gradle wrong, my nix expression is the only one using `, gradle` as input to the derivation. Struggling to find an example using Gradle.
