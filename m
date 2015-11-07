From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.3.8 -> 0.3.9
Date: Sat, 07 Nov 2015 17:34:09 +0000
Message-ID: <10786.c154727848@nixpkgs.nixlore.dev>
In-Reply-To: <10786@nixpkgs.nixlore.dev>
References: <10786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10786#issuecomment-154727848
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar When applying your disable example I get this now:
`error: go-ipfs-2015-10-30 not supported for go 1.5`

Which is wrong, as I have `go15Packages.ipfs` in my configuration, and it builds just fine.
