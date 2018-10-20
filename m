From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backports misc. fixes for the new ofborg eval time checks
Date: Sat, 20 Oct 2018 00:08:33 +0000
Message-ID: <48692.c431531211@nixpkgs.nixlore.dev>
In-Reply-To: <48692@nixpkgs.nixlore.dev>
References: <48692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48692#issuecomment-431531211
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is merged without the equivalent change to the vim-plugins as that change is not required for fixing ofborg evals.

If the ofborg checks are updated to dig-in deeply in the attribute sets, then I guess it'll have to be ported, but in all cases, it's not a matter of backporting, there is a merge conflict.
