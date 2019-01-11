From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Fri, 11 Jan 2019 12:22:25 +0000
Message-ID: <50939.c453500744@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-453500744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo it is still a good idea to stick with `buildGoPackage` as this automatically makes cross-compiling works. Also see https://github.com/NixOS/nixpkgs/issues/52469#issue-392093183 for further motivations.
