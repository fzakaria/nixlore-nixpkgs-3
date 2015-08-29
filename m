From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages networkx: 1.9.1 -> 1.10
Date: Sat, 29 Aug 2015 10:38:27 +0000
Message-ID: <9256.c135969913@nixpkgs.nixlore.dev>
In-Reply-To: <9256@nixpkgs.nixlore.dev>
References: <9256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9256#issuecomment-135969913
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman it runs now on all Python versions except PyPy without disabling tests. PyPy is disabled because its currently incompatible. 

Tested with nox-review wip
