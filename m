From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld: -rpath can only be used when targeting Mac OS X 10.5 or later
Date: Sat, 02 Jun 2018 15:19:53 +0000
Message-ID: <40787.c394094659@nixpkgs.nixlore.dev>
In-Reply-To: <40787@nixpkgs.nixlore.dev>
References: <40787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40787#issuecomment-394094659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra `--rpath` generated from ld-wrapper should already be disabled when building for Darwin too.
