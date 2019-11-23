From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix steam build under `allowAliases = false`
Date: Sat, 23 Nov 2019 19:27:09 +0000
Message-ID: <73950.c557825882@nixpkgs.nixlore.dev>
In-Reply-To: <73950@nixpkgs.nixlore.dev>
References: <73950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73950#issuecomment-557825882
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My general feeling is that we should only have them enabled outside CI, or *maybe* have a separate CI run confirming that they don't cause trouble. We should only be using aliases to provide guarantees to outside consumers. Use within nixpkgs should be fixed in the same PR as a name change.
