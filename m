From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Mon, 09 Feb 2015 14:25:17 +0000
Message-ID: <6244.c73516220@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-73516220
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has disappeared on my machine. I contemplated deleting the `default` profile, because I don't use it anyway, and so I ended up listing its contents and found some ancient package installed in there, which I probably added months ago for some temporary purposes, but then I forget to remove it again. Anyway, I removed that  package from the profile -- which is now empty -- and since then garbage collection works fine, like it used to. Now what?
