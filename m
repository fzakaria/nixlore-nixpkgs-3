From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Mon, 28 Jun 2021 17:38:01 +0000
Message-ID: <59999.c869880571@nixpkgs.nixlore.dev>
In-Reply-To: <59999@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#issuecomment-869880571
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the PR description's motivation be augmented to describe the problem and the fixes?
I'm aware of the mtime fixes but not the other canonicalizations that are needed.

Doing it in a hook vs the fixupPhase is also of interest (see earlier comment)
