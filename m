From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: place cross-compiled target libraries in lib output
Date: Fri, 06 Mar 2020 03:55:33 +0000
Message-ID: <81844.c595587962@nixpkgs.nixlore.dev>
In-Reply-To: <81844@nixpkgs.nixlore.dev>
References: <81844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81844#issuecomment-595587962
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Yes, but my goal is also to build (or at least have build outputs as if we built) standard libraries like regular libraries, which means everything goes in `$lib/lib`. Given using GCC's monolithic build system, that would mean putting target vs host libs in separate outputs so they would both be in `$output/lib`.
