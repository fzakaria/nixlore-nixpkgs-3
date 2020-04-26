From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Sun, 26 Apr 2020 03:18:00 +0000
Message-ID: <83253.c619474239@nixpkgs.nixlore.dev>
In-Reply-To: <83253@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#issuecomment-619474239
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch - deleted missing reference in go_1_12. I don't see go_1_11 in aliases.nix, so it seems like it's unlikely to be needed? And this + bazel-watcher seems to have fixed the bot :)
