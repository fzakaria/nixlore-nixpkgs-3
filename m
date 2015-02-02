From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update 0ad 0.0.16 -> 0.0.17
Date: Mon, 02 Feb 2015 12:24:01 +0000
Message-ID: <6097.c72449360@nixpkgs.nixlore.dev>
In-Reply-To: <6097@nixpkgs.nixlore.dev>
References: <6097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6097#issuecomment-72449360
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, i got it working with `nix.useChroot = true;`

@waylon531 

could you please add `--without-tests` as a premake4 option ? I guess this also makes the `broken = true;` obsolete for this derivation.
