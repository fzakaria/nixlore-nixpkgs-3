From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Sun, 21 May 2017 23:57:13 +0000
Message-ID: <25980.c302972126@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-302972126
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in this PR: a ton of (still slightly messy) testing support. I found I wasn't able to keep all the concerns involved here straight between the occassional work sessions I've been able to make for it. After the fact I found `runTests` in debux.nix; that function is simpler, but the results are less complete. I'm biased, certainly.
