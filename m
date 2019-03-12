From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dqlite: 0.2.5 -> 0.2.6, sqlite-replication: 3.24 -> 3.27.2
Date: Tue, 12 Mar 2019 15:53:09 +0000
Message-ID: <57525.c472059547@nixpkgs.nixlore.dev>
In-Reply-To: <57525@nixpkgs.nixlore.dev>
References: <57525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57525#issuecomment-472059547
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lxd` doesn't build with latest `dqlite`, due to changes in logging interface apparently (even after bumping to new 3.11).  Revisit later, perhaps? :)
