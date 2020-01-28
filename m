From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: dont clobber src /w gen code
Date: Tue, 28 Jan 2020 14:30:54 +0000
Message-ID: <78414.r349416352@nixpkgs.nixlore.dev>
In-Reply-To: <78414@nixpkgs.nixlore.dev>
References: <78414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78414#pullrequestreview-349416352
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I saw this PR I crated another one that just removes the whole overlaying mechanism as it seems to not be relevant (anymore?). It also adds as test case so we don't silently break this in the next refactor:

https://github.com/NixOS/nixpkgs/pull/78706
