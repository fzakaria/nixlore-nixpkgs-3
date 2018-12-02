From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cmakeBuildType and dontAddCmakeBuildType variables to be able to make Debug builds.
Date: Sun, 02 Dec 2018 22:07:09 +0000
Message-ID: <17828.c443546714@nixpkgs.nixlore.dev>
In-Reply-To: <17828@nixpkgs.nixlore.dev>
References: <17828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17828#issuecomment-443546714
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Isn't this fixed now?

`cmakeBuildType` is now supported:
https://github.com/NixOS/nixpkgs/blob/92a87115221e9deda39a2f4d553de615a9378392/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L71
