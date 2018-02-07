From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 07 Feb 2018 21:13:31 +0000
Message-ID: <34387.c363912526@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-363912526
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that makes sense, thanks.

My other question is resolved by the way: `generate-cmdlist.sh` is explicitly called by `/bin/sh`, making the shebang irrelevant.
