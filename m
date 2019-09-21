From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix dump
Date: Sat, 21 Sep 2019 09:33:36 +0000
Message-ID: <69201.c533783612@nixpkgs.nixlore.dev>
In-Reply-To: <69201@nixpkgs.nixlore.dev>
References: <69201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69201#issuecomment-533783612
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0deaddict That's on purpose, that's what `-x` does :)

Because it becomes a new commit hash on another head, and then it's nice to have that reference to the original commit.
