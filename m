From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [PoC] fetchurl: use Software Heritage as a content addressable mirror
Date: Sat, 06 Jul 2019 21:13:27 +0000
Message-ID: <53787.c508953993@nixpkgs.nixlore.dev>
In-Reply-To: <53787@nixpkgs.nixlore.dev>
References: <53787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53787#issuecomment-508953993
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric According to https://issues.guix.info/issue/33432, it seems they fallback to Software Heritage for their git fetcher. They can use the commit id as an identifier. 
 @veprbl Why using nix-hash is an issue (I was not able to find an another tool to do this actually)?
