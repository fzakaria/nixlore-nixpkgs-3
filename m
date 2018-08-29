From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 29 Aug 2018 09:22:28 +0000
Message-ID: <45432.c416886054@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416886054
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on staging. 
I won't make ofborg rebuild everything on staging, it is likely to time out (llvm, mesa,..).
But let's at least try `texlive.bin.core` which has fewer dependencies as a final check.
@GrahamcOfBorg build texlive.bin.core
