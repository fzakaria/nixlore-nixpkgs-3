From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Fri, 10 Oct 2014 17:06:33 +0000
Message-ID: <4440.c58685025@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-58685025
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't we have this kind of patch for git but ended up reverting it a few months ago?

Personally, I'd much rather ship an $out/etc/profile.d/git.sh script that sets up the environment properly than adding a wrapper around git.
