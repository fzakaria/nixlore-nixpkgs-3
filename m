From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang.override { stdenv = overrideCC stdenv gcc49; } uses gcc 4.8 stdlib
Date: Sat, 14 Mar 2015 04:00:23 +0000
Message-ID: <6798.c79814690@nixpkgs.nixlore.dev>
In-Reply-To: <6798@nixpkgs.nixlore.dev>
References: <6798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6798#issuecomment-79814690
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works if you override clang-unwrapped. Presumably by design.
