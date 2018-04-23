From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskrsync: fix argv0
Date: Mon, 23 Apr 2018 06:36:46 +0000
Message-ID: <39339.c383469733@nixpkgs.nixlore.dev>
In-Reply-To: <39339@nixpkgs.nixlore.dev>
References: <39339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39339#issuecomment-383469733
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but this should be backported too: https://github.com/NixOS/nixpkgs/pull/37969

That PR adds wrapping to support SSH and this PR fixes that wrapping.

Without these PRs, diskrsync won't work for remote hosts.
