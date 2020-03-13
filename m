From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 13 Mar 2020 20:35:29 +0000
Message-ID: <81626.c598900829@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-598900829
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gnome3.gnome-keyring: what does "remove with patch mean"?

Hmm, not sure how that got there tbh :laughing: Might be a stray paste, or the context got squashed away and I forgot to remove the comment.

> why does telepathy-mission-control build without this patch? https://gitlab.gnome.org/GNOME/polari/-/merge_requests/141/diffs#diff-content-373749d31532debf6a5e9a4107e2ab4b29903889 or will it be a runtime error?

Hmm, yeah, that does look strange. We don't pass any custom build flags (ignore deprecation etc.) so not sure tbh. As you say, might be runtime :confused: 

> More wrong commite names:

Added to the gnome-3.36 project. Should've just cherry picked the auto commit pr again to avoid these kind of mistakes.
