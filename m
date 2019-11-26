From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: 20191018 -> 20191111
Date: Tue, 26 Nov 2019 07:17:27 +0000
Message-ID: <74125.c558495280@nixpkgs.nixlore.dev>
In-Reply-To: <74125@nixpkgs.nixlore.dev>
References: <74125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74125#issuecomment-558495280
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an expert here, but it looks like a too strict lint setting that doesn't take into account that some operations are noops on some architectures. I’ll report it upstream.

Why does the builder not report a build on `x86_64-darwin`?
