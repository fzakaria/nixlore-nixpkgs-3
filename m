From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-interactive-rebase-tool: init
Date: Sun, 02 Feb 2020 09:11:17 +0000
Message-ID: <79078.r351928758@nixpkgs.nixlore.dev>
In-Reply-To: <79078@nixpkgs.nixlore.dev>
References: <79078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79078#pullrequestreview-351928758
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests work fine now, squashed the three commits together into a single one (with this tool btw :)).

Hmm, for instance you could build a derivation that tries to access the network. With sandboxing enbled it should definetely fail.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
