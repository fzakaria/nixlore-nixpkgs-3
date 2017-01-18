From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Wed, 18 Jan 2017 21:16:27 +0000
Message-ID: <21734.c273604190@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-273604190
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> “It prefetches stuff. Oh, by the way, it also overwrites code in the repository.”

Well, it writes to the file you told it to (via `--output`), which isn't usually a feature that warrants specific mention in the name of a tool. Having `-and-` in the title of a package seems pretty awkward to me. Does anyone else have strong opinions on the name? I'd be OK renaming it to `nix-update-source`, but I'd rather not rename it more than once if I can help it ;)

Do you'd agree that `nix-update-source` is specific enough, @Profpatsch? Perhaps prefetching doesn't imply updating, but I'd say that updating a source implies prefetching.
