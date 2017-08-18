From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Fri, 18 Aug 2017 14:22:01 +0000
Message-ID: <26350.c323367072@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#issuecomment-323367072
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@binaryphile w.r.t. gohai: yeah, I saw it complain about it in logs but could not determine the cause.

w.r.t. everything else; this code was written for a multiple machine NixOS deployment; we are now however in process of moving into kubernetes with containers and so this became a much lower piority: we still have NixOS boxes using it but not as many. If someone is interested in getting these changes landed sooner than later (with any amends), please don't hesitate to pick up this work. If not, I may eventually get around to addressing any comments myself though the priority for that is much lower now.
