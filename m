From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: enable `__structuredAttrs` in `stdenv.mkDerivation`
Date: Wed, 31 Jul 2019 19:21:58 +0000
Message-ID: <65686.c516985793@nixpkgs.nixlore.dev>
In-Reply-To: <65686@nixpkgs.nixlore.dev>
References: <65686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65686#issuecomment-516985793
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `.attrs.sh` is bash-compatible, the declared attributes are different than what existed. E.g., the output `$out` is now `${outputs["out"]}`. I suppose for compatibility we should ensure the original variables still function.
