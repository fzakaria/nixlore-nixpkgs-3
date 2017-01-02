From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Mon, 02 Jan 2017 15:49:55 +0000
Message-ID: <20794.c269988821@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-269988821
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps not the right place to ask but anyway: Would it be possible to compile Tensorflow from source instead of installing binary wheel? I tried it but the bazel build system seems to make it very difficult because it does a bit what Nix should do (handles and installs dependencies). But any insight whether it would be possible and how?
