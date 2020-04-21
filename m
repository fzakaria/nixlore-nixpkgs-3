From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babashka: 0.0.78 -> 0.0.89
Date: Tue, 21 Apr 2020 23:43:23 +0000
Message-ID: <84350.c617467563@nixpkgs.nixlore.dev>
In-Reply-To: <84350@nixpkgs.nixlore.dev>
References: <84350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84350#issuecomment-617467563
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry not jvmci8, but substratevm expects jdk home with jvmci8 (in graal8's case) with .a libraries, and those have to come from jdk8 hotspot. With oracle using their own build farm to produce these files (ref. https://github.com/graalvm/openjdk8-jvmci-builder/issues/11 ) it makes this bit difficult path to get right.
