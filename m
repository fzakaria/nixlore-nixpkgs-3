From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Fri, 13 Oct 2017 03:55:46 +0000
Message-ID: <29954.c336343753@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#issuecomment-336343753
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay, I'm on a two week vacation and don't have much time for computer activities.

No problem at all, there's no rush, enjoy! :smile: :raised_hands:

> hydra does not build cjson for darwin, so I'm going to assume that we are not breaking it.

Just to be clear, I didn't test on darwin myself, I was just referring to the travis build, but cool! :+1:

> This can also be accomplished with the `--check` option.

Oh sweet, thank you. This isn't on the man page for `nix-build`.

Thanks for taking the time to review during your vacation. 😊
