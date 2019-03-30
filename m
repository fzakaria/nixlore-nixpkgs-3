From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 08:32:27 +0000
Message-ID: <58147.c478220605@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478220605
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on master `bazel` is ok because it was built from before the change, so it's still cached.

I'm trying to confirm if 0.22 still builds on master now with: https://github.com/NixOS/nixpkgs/pull/58557

Just needs someone to kick-off a Hydra build.

Good tip about `extra-sandbox-paths`
