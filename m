From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DMD to provide libphobos2.so.x.y
Date: Mon, 14 Jan 2019 19:57:04 +0000
Message-ID: <53886.c454140314@nixpkgs.nixlore.dev>
In-Reply-To: <53886@nixpkgs.nixlore.dev>
References: <53886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53886#issuecomment-454140314
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you are at an old revision? Try updating to the newest revision.
dub 1.13.0 was being built on hydra: https://hydra.nixos.org/eval/1500084?filter=dub&compare=1500059&full=#tabs-still-succeed

That would not have been possible if the fix wasn't already incorporated into upstream. Here you see the commit which fixed it upstream: https://github.com/dlang/dub/commit/2045a9512229cd85d20b89717e3b534c375578fa
