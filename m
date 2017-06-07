From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add plugins to support importing and updating
Date: Wed, 07 Jun 2017 19:46:04 +0000
Message-ID: <26393.c306904304@nixpkgs.nixlore.dev>
In-Reply-To: <26393@nixpkgs.nixlore.dev>
References: <26393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26393#issuecomment-306904304
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I would prefer a more dynamic solution that includes all dependencies for the plugins the user can activate specifically. For instance like the vim or emacs plugins. On the other hand, merging this hack wouldn't probably hurt regular pass users.
