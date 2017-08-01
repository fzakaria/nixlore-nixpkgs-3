From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmw-tes3mp: init at 0.6.0
Date: Tue, 01 Aug 2017 02:07:05 +0000
Message-ID: <27646.c319247244@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646#issuecomment-319247244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar This is what works for me. Is `leaveDotGit = false` absolutely required? Because, the build is non-deterministic either way.

Regarding testing, most of servers today do periodic updates by script and run 0.6.0-current, not release. The game seems to use strict revision client-server matching, so only few servers will be available for gameplay. Self hosting and package override are another options, of course.
