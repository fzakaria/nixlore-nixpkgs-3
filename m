From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 02 Sep 2021 01:28:06 +0000
Message-ID: <66415.c911002188@nixpkgs.nixlore.dev>
In-Reply-To: <66415@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#issuecomment-911002188
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something about the last round of changes I made to address review comments on the modules have resulted in `nixos-rebuild` with the crossfire server enabled consuming large (20+GB) amounts of memory, so I'm going to look into that and report back when it's fixed.
