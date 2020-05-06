From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: Add a doc output for the HTML and text files
Date: Wed, 06 May 2020 11:44:13 +0000
Message-ID: <86848.c624601091@nixpkgs.nixlore.dev>
In-Reply-To: <86848@nixpkgs.nixlore.dev>
References: <86848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86848#issuecomment-624601091
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the only reservation I have is that the doc output isn't very discoverable

Yes, that's unfortunate and AFAIK we don't have a good solution for this (we could add an alias like `git-doc = git.doc` or a flag like `withDocumentation ? false` but both of those seem to make things only worse).

> Or is there a nixpkgs-wide setting?

On NixOS there's `environment.extraOutputsToInstall` but I doubt that many use it for `doc`.
