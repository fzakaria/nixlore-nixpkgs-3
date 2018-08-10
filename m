From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Newtonsoft.Json: 6.0.8 -> 11.0.2
Date: Fri, 10 Aug 2018 23:50:33 +0000
Message-ID: <44478.r145426168@nixpkgs.nixlore.dev>
In-Reply-To: <44478@nixpkgs.nixlore.dev>
References: <44478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44478#pullrequestreview-145426168
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the update!

Is it be possible the first two commits (about vym) and the last commit (about monodevelop) were accidentally added to the branch? They don't seem to be related to `Newtonsoft.Json` changes. (A rebase would probably get rid of your first stow-away commits.)

Purging them from the branch, then squashing/rebasing to master would be necessary to, then, merge this.

* * *

As for the update, it removes a bunch of code (no code is good code), so if it doesn't cause issues elsewhere (to be tested) it'll probably be fine.
