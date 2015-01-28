From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: Update to 3.0.4.
Date: Wed, 28 Jan 2015 22:31:35 +0000
Message-ID: <6035.c71930888@nixpkgs.nixlore.dev>
In-Reply-To: <6035@nixpkgs.nixlore.dev>
References: <6035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6035#issuecomment-71930888
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That change triggers a re-build of `stdenv`. I suppose that means we'll need some testing beforehand because almost everything depends on this package, and after testing has succeeded, we should merge it by way of `staging` -- not directly to `master`.
