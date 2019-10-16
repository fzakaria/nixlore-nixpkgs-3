From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Wed, 16 Oct 2019 01:14:59 +0000
Message-ID: <70971.c542468059@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-542468059
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cp: cannot stat 'devilutionx': No such file or directory`

Seems like a differently named executable is produced on `darwin`. If we had access to a `darwin` box we could simply insert an `echo` to tell us what is in that directory and go from there...
