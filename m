From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: 0.22.3 -> 0.23.7
Date: Wed, 23 Dec 2026 11:31:42 +0000
Message-ID: <603275.c7990895912@nixpkgs.nixlore.dev>
In-Reply-To: <603275@nixpkgs.nixlore.dev>
References: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275#issuecomment-7990895912
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Parry-97 thanks! I checked `gitbutler` on current master (312c8f75ae87): it builds, since it already has aws-lc, libgit2, oniguruma and sqlite in `buildInputs`. Only `but` needed this fix.

@getchoo could you review and merge this? It fixes #606013 and has approvals from the package maintainer and ilkecan.
