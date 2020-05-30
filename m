From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add python packages: pyensembl and its dependencies, gffutils, pyBigWig
Date: Sat, 30 May 2020 11:22:51 +0000
Message-ID: <87551.c636317091@nixpkgs.nixlore.dev>
In-Reply-To: <87551@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551#issuecomment-636317091
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks for pointing this out. The module 'pybigwig' already existed in the correct format (lowercase) so I just reverted that commit. 

I cannot guarantee to maintain the packages in a timely manner, but will try to update their versions from time to time.

I'm rebasing to master now and will push then. 

New rebase is here: https://github.com/NixOS/nixpkgs/pull/89213
I close this one.
