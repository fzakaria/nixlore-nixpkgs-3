From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Wed, 15 Apr 2020 08:34:49 +0000
Message-ID: <85247.c613900095@nixpkgs.nixlore.dev>
In-Reply-To: <85247@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#issuecomment-613900095
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a policy on GPG keys? For example requiring maintainers to use that key to sing commit once in the maintainer-list.nix?

Signatures on commits in combination with fingerprints in the maintainer list allows us to tell whether a commit was made by a specific author in the maintainers list. But that's in itself is more of a means than an end.

A policy that requires signatures in any way is bound to add hurdles to maintainership. If we want to move any further in that direction, we should have a clear picture of the intended goals, and how the introduced policies support those. (All of that is probably also far out of scope of this poor PR ;)
