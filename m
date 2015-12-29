From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchFromBitbucket` should strip .hg_archival.txt files before hashing
Date: Tue, 29 Dec 2015 15:02:32 +0000
Message-ID: <12012.c167805472@nixpkgs.nixlore.dev>
In-Reply-To: <12012@nixpkgs.nixlore.dev>
References: <12012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12012#issuecomment-167805472
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, since this is basically a Bitbucket/mercurial flaw and not a single package other than inflect even uses `fetchFromBitbucket`, I'm not too convinced that this needs an immediate fix. I'll just update #12002 to use `fetchhg` for now.
