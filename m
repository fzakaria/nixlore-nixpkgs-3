From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: 10.0.2 -> 11.0.1
Date: Mon, 29 Oct 2018 00:51:24 +0000
Message-ID: <48326.c433758822@nixpkgs.nixlore.dev>
In-Reply-To: <48326@nixpkgs.nixlore.dev>
References: <48326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48326#issuecomment-433758822
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good, `bazel_jdk11` builds and runs correctly with `1bd7b98c7975136ddd6183a155e90688fd5b3e43`. I wasn't able to test building java 11 code with it because your branch doesn't have `bazel-0.18.0` from current master, but only `bazel-0.17.1` from an older point, but I think it should be ok as far as the jdk is concerned.
