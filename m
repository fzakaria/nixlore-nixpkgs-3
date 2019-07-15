From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyspark: call wrapped python script correctly
Date: Mon, 15 Jul 2019 02:42:09 +0000
Message-ID: <64740.r261617536@nixpkgs.nixlore.dev>
In-Reply-To: <64740@nixpkgs.nixlore.dev>
References: <64740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64740#pullrequestreview-261617536
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option may be to just patch the (eventually) wrapped python script to hand back the exact home of spark, instead of worry about the env var logic. One of the benefits of nix :).

example commit, if im talking gibberish https://github.com/NixOS/nixpkgs/pull/64551/commits/06960ac6a7b58af84aeccd208b663443b39a6600
