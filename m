From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed leaveDotGit from fetchgit, since it's broken by design.
Date: Mon, 10 Nov 2014 15:18:13 +0000
Message-ID: <4752.c62398157@nixpkgs.nixlore.dev>
In-Reply-To: <4752@nixpkgs.nixlore.dev>
References: <4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4752#issuecomment-62398157
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I need leaveDotGit to build a certain project at work. Without a reasonable .git/ directory the build fails really hard... (And I don't have control over the build system.)

I understand that leaveDotGit is "fragile". But as long as it's deterministic _for a certain git derivation_, can't we let it live?
