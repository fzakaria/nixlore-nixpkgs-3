From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] colordiff, debian-goodies, git-open, gitstatus and 3 more: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:10:08 +0000
Message-ID: <605540.c7914778509@nixpkgs.nixlore.dev>
In-Reply-To: <605540@nixpkgs.nixlore.dev>
References: <605540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605540#issuecomment-7914778509
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221141008.MJ1iEor1wRaE6vskxd9LmrEZ67DMV3NbP1zBpGnqrts@z>

Why supersede an seemingly identical PR? What checks have you done to ensure the output and log are the same? May I suggest `difflog` and `diffoscope-nix` from https://github.com/Artturin/nix-utility-tools
