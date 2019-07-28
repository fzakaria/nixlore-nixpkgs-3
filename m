From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 21:45:02 +0000
Message-ID: <64047.c515797679@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-515797679
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Thanks, I totally missed your comment. I was thinking about making two derivations like you said but I thought of how to do it with `nix-shell` faster than otherwise. Now that I actually know how to run the tests I might try the latter though.

Currently stuck on `/nix/store/dwi186iqm6p3kfncfsl62fbfwfry1yci-python3-3.7.3/bin/python3.7: can't open file 'nix_run_setup': [Errno 2] No such file or directory` in `nix-build`, but maybe more on that later.
...Which might be exactly what @lopsided98 worked around as discussed above...
