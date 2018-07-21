From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Sat, 21 Jul 2018 12:51:20 +0000
Message-ID: <42885.c406794776@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-406794776
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My last commit should fix the architecture detection for aarch64. I've checked that it still builds on Linux x86_64 and Darwin.

@gebner Could you please start a new build on `aarch64-linux` to check if it builds on this platform? (ideally with a longer time limit to avoid the time-out error).
