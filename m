From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.0.0 -> 2.2.0
Date: Sun, 24 Nov 2019 12:40:43 +0000
Message-ID: <60607.c557884678@nixpkgs.nixlore.dev>
In-Reply-To: <60607@nixpkgs.nixlore.dev>
References: <60607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60607#issuecomment-557884678
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You think just keeping the latest would be fine?

That's my understanding of the recommended best practices. See https://nixos.org/nixpkgs/manual/#sec-versioning
Also this thread has more info and rationale: https://github.com/NixOS/nixpkgs/issues/36266

So unless there is value to keep various versions (for instance if several versions are popular that are incompatible) then I would say there should be only the latest version in nixpkgs.
