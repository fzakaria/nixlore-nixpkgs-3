From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Tue, 26 Jun 2018 10:51:53 +0000
Message-ID: <41876.c400265608@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#issuecomment-400265608
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison By convention, git-related tools in nixpkgs are not added to
the top level but bundled under gitAndTools. I added a commit to move it there.
It can now be installed as `gitAndTools.git-sync`.
