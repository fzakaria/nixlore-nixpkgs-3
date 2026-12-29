From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 17:30:58 +0000
Message-ID: <608946.r6548706392@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#pullrequestreview-6548706392
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let me put it this way: in the past, it was common practice to omit `__structuredAttrs = true;` and `strictDeps = true;` in derivations. Nowadays, that is simply no longer the standard. Just because there is some outdated code in the repository, it doesn't mean that code always has to remain outdated. We want to continue developing `nixpkgs` incrementally. If you say, "No, I want my code to stay as it is," then that’s your prerogative. I can only suggest, "It would be better if you did it this way or that way," but I cannot force you to do so. Besides, I don’t have merge rights, so another reviewer will have to assess this regardless. Your code passes all the checks—that’s good. It solves the exact problem for which the pull request was submitted—that’s also good. What still bothers me is the code duplication. It’s really unnecessary. The rest is up to you.
