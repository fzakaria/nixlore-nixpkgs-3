From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Sat, 26 Oct 2019 18:22:56 +0000
Message-ID: <70520.c546627491@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-546627491
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Right, but from the above conversation it feels to me as if this PR is going to get stuck in "what would the philosophically correct solution be" limbo while leaving the immediate issue unsolved. As this is a significant health issue, that would be a serious problem to me.

I'd rather just see an immediate solution applied (and backported to stable), and - if necessary - that solution getting replaced with a more generic/philosophically-correct one later.
