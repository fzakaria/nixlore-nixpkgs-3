From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: 4.13.0 -> 5.0.0
Date: Mon, 31 Dec 2018 03:00:32 +0000
Message-ID: <50341.c450603568@nixpkgs.nixlore.dev>
In-Reply-To: <50341@nixpkgs.nixlore.dev>
References: <50341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50341#issuecomment-450603568
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to eliminate the duplication of package declarations? Similar to python2/3. I'd think only the compilers should differ between 4 and 5, while packages generally can stay compatible with both versions.
