From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap : 4.4.12 -> 4.8.3
Date: Fri, 03 Jun 2016 14:16:22 +0000
Message-ID: <15939.c223590607@nixpkgs.nixlore.dev>
In-Reply-To: <15939@nixpkgs.nixlore.dev>
References: <15939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15939#issuecomment-223590607
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of a shell script which has `#!/usr/bin/env bash` hard-wired at the top, which isn't set as executable (so I have to chmod it). What's the best way of fixing that? (sorry, not very knowledgeable)
