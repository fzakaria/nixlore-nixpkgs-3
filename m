From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 20:37:31 +0000
Message-ID: <28001.c320773761@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-320773761
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, as a `stdenv`/platform developer, my life would be significantly less happy if I had to build GHC from scratch a few times every time I changed something. I do however think it would be nice to have an additional layer of validation we could opt into during development somehow, but I'm not sure what that would look like.
