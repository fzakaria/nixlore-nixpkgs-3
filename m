From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim: 9.2.1252 -> 9.2.1628
Date: Wed, 30 Dec 2026 04:14:30 +0000
Message-ID: <591944.r6555260610@nixpkgs.nixlore.dev>
In-Reply-To: <591944@nixpkgs.nixlore.dev>
References: <591944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591944#pullrequestreview-6555260610
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've pushed a couple commits to bring vim and neovim changes under the 500 mark. They were only over it for dumb reasons. This'll be the last PR with this rebuild count.

I also fixed the tests on Darwin, which had slightly rotted.

I also updated to the most recent release v9.2.1628. Happy new year.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
