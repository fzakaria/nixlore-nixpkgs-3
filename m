From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make wrapper?
Date: Mon, 28 Nov 2016 04:58:54 +0000
Message-ID: <20760.c263183802@nixpkgs.nixlore.dev>
In-Reply-To: <20760@nixpkgs.nixlore.dev>
References: <20760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20760#issuecomment-263183802
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it **should** just be ```make $makeFlags``` but right now that's not how it works.

[pkgs/stdenv/generic/setup.sh](https://github.com/NixOS/nixpkgs/blob/d1055c0ed763286ec991a0caf286769f0bb3466e/pkgs/stdenv/generic/setup.sh#L692-L709)
