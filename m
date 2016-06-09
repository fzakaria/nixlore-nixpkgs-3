From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Thu, 09 Jun 2016 12:38:35 +0000
Message-ID: <16017.c224882020@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-224882020
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm `git-lfs` fails on master too. I think its related to https://github.com/NixOS/nixpkgs/pull/16042. I reverted it to Go 1.5 for a quick fix.
It also strange that travis built it on my fork without errors :/ Overall I'm not very pleased how nixpkgs CI builds works on travis. This could be my next target in nixpkgs ;)
