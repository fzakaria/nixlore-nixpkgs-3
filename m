From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] treewide: remove stale pkgs/games references
Date: Wed, 23 Dec 2026 15:56:42 +0000
Message-ID: <595240.r6482541459@nixpkgs.nixlore.dev>
In-Reply-To: <595240@nixpkgs.nixlore.dev>
References: <595240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595240#pullrequestreview-6482541459
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The premise doesn't hold on 26.05: that release still has `pkgs/games`. Some of the changes here might be appropriate for back-application, e.g. detecting steam packages, but that'll require a manual backport.
