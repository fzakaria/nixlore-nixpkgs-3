From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.23.0
Date: Fri, 08 Mar 2019 00:52:50 +0000
Message-ID: <56587.c470761168@nixpkgs.nixlore.dev>
In-Reply-To: <56587@nixpkgs.nixlore.dev>
References: <56587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56587#issuecomment-470761168
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you check out a5aca72 (update to 0.22), you can download bazel 0.22 from the darwin binary cache, so I assume it did work with sandbox enabled before this PR.

Yeah it definitely does on hydra, but on my laptop I get a completely different error, and it's the same error with or without this PR. I've had that error since the first time I tried the Bazel derivation, on both of my laptops so I didn't spend any further time trying to fix it.

It's very hard to debug the hydra in those rare situations where building with sandbox locally doesn't behave the same. I hit the same issue on `bazel-remote`. 😢
