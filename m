From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: generate last_commit_position.h without git
Date: Sun, 16 Sep 2018 08:18:41 +0000
Message-ID: <46721.c421721936@nixpkgs.nixlore.dev>
In-Reply-To: <46721@nixpkgs.nixlore.dev>
References: <46721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46721#issuecomment-421721936
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how `leaveDotGit` could be made deterministic, when we update git. Every version could change the internal format.
