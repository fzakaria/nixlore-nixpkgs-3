From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: bash needs to be in buildInputs
Date: Sat, 16 Dec 2017 23:10:28 +0000
Message-ID: <32616.c352218280@nixpkgs.nixlore.dev>
In-Reply-To: <32616@nixpkgs.nixlore.dev>
References: <32616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32616#issuecomment-352218280
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a clean Nix store, the bazel binary will fail because the bash passed into this derivation isn't present.
