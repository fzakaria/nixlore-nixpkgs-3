From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 1.38.28 -> 1.39.1
Date: Sun, 12 Jul 2020 05:55:43 +0000
Message-ID: <75849.c657179229@nixpkgs.nixlore.dev>
In-Reply-To: <75849@nixpkgs.nixlore.dev>
References: <75849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75849#issuecomment-657179229
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit confused, not sure whether this is the right place to ask questions but I'd like to try :)

1. It seems to me that even without this PR the version specified in `master` branch is already 1.39.1
2. However, when `nix-build` the `master`, it produces `em++` and `emcc` with version `1.38.24`
3. On the other hand I am looking for `emscripten > 1.39.9` for a breaking change. Should we go directly to a higher version? How I can help?

Thanks!
