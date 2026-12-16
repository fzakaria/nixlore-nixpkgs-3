From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] filen-desktop: 3.0.53 -> 3.0.55, fix runtime issues
Date: Wed, 16 Dec 2026 23:03:14 +0000
Message-ID: <599058.r6381982564@nixpkgs.nixlore.dev>
In-Reply-To: <599058@nixpkgs.nixlore.dev>
References: <599058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599058#pullrequestreview-6381982564
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested on darwin, works for my sync use case.

Haven't personally tested the rclone/drive-stream use cases myself yet.

Noting that v43 Electron is EOL in ~15 days. 
IMO, this PR's approach to pin this package to what upstream uses seems best, rather than trying to patch/hack compatibility for new Electron version before upstream gets there.

LGTM.
