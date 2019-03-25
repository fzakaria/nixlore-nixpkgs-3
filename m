From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Mon, 25 Mar 2019 11:48:25 +0000
Message-ID: <58147.c476162730@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-476162730
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, my error above is with `sandbox = false` (I suspect it's a CPP or C toolchain issue).

If I build with `sandbox = true` I get `failed with exit code 134` so I suspect I'm doing something that is banned in sandbox mode.
