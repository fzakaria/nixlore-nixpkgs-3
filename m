From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: init at v3.0.0
Date: Wed, 19 Sep 2018 15:18:23 +0000
Message-ID: <46112.c422843666@nixpkgs.nixlore.dev>
In-Reply-To: <46112@nixpkgs.nixlore.dev>
References: <46112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46112#issuecomment-422843666
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better! My thoughts:

Though I can see the usefulness of having a `filterSource` that uses the patterns from `.gitignore` files, it is not clear to me when this becomes useful. There is the start of an example in the "Motivation" section, but it is incomplete.

References to the original repository should be removed.
