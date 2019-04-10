From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.10 -> 4.10.2
Date: Wed, 10 Apr 2019 15:44:51 +0000
Message-ID: <59144.c481745991@nixpkgs.nixlore.dev>
In-Reply-To: <59144@nixpkgs.nixlore.dev>
References: <59144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59144#issuecomment-481745991
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local build of `sambaFull` on x86_64-linux fails in configurePhase with
`Samba AD DC and --enable-selftest requires lmdb 0.9.16 or later`
(based on master 180aa2125 with this PR)
