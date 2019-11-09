From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.InteractionTrees: init at 1.0.0
Date: Sat, 09 Nov 2019 07:19:50 +0000
Message-ID: <73075.c552074265@nixpkgs.nixlore.dev>
In-Reply-To: <73075@nixpkgs.nixlore.dev>
References: <73075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73075#issuecomment-552074265
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you package too many versions of a library, the configuration space may blow up. Most configurations are thus untested and quality of the package set decreases.

It is hard to fix InteractionTrees to make it compatible with latest coq-ext-lib? According to the changelog (https://github.com/coq-community/coq-ext-lib/releases/tag/v0.10.3), there are no breaking changes in that version…
