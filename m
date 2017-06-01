From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Thu, 01 Jun 2017 19:31:10 +0000
Message-ID: <24708.c305596461@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-305596461
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I do too, but I also don't want massive expressions that deviate significantly from how upstream treats things and are only understood by 2 nix contributors, so everyone else is afraid to touch them. The two goals don't have to be at odds, but it'll take exceptional creativity/cleverness to get a simple expression that also produces independent derivations 😄
