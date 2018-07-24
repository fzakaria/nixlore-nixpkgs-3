From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel with rules_typescript does not work
Date: Tue, 24 Jul 2018 21:18:54 +0000
Message-ID: <43955.c407555625@nixpkgs.nixlore.dev>
In-Reply-To: <43955@nixpkgs.nixlore.dev>
References: <43955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43955#issuecomment-407555625
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes I agree. I filed a [PR upstream](https://github.com/bazelbuild/rules_typescript/pull/235) but I doubt it will go through. But since `runfiles.bash` is used by many rules, we should probably patch it instead.
