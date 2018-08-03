From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Fri, 03 Aug 2018 13:33:35 +0000
Message-ID: <43281.c410255097@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#issuecomment-410255097
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8.3 was released :tada:

I've rebased and squashed the intermediate rc updates. The final build is still running but in the meantime:

@bjornfor @jgeerds @FRidh: Unfortunately there was no new ipython release. Is it okay to backport that patch in https://github.com/NixOS/nixpkgs/pull/43281/commits/86f058c8427da6a563b799aecf6c4cccdd395278? It has been accepted upstream.

Edit: Tests pass.
