From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Thu, 17 Feb 2022 18:48:19 +0000
Message-ID: <53458.c1043296694@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-1043296694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth See https://github.com/NixOS/nixpkgs/pull/160489#issuecomment-1043295380, `mkForce` and co. still work. `types.anything` would be too strict for things like `pkgs`, where it would recurse into the whole thing
