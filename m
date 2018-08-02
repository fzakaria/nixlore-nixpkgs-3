From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken packges that do not build
Date: Thu, 02 Aug 2018 19:49:56 +0000
Message-ID: <44378.c410046873@nixpkgs.nixlore.dev>
In-Reply-To: <44378@nixpkgs.nixlore.dev>
References: <44378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44378#issuecomment-410046873
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split your changes into separate commits (in most cases one commit per package), for easier review and cleaner history. If possible try to `git cherry-pick -x` the corresponding changes from master so we can track each change to its origin.
