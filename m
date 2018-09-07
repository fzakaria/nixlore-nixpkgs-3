From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvim: E25: GUI cannot be used: Not enabled at compile time
Date: Fri, 07 Sep 2018 08:22:45 +0000
Message-ID: <46224.c419362420@nixpkgs.nixlore.dev>
In-Reply-To: <46224@nixpkgs.nixlore.dev>
References: <46224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46224#issuecomment-419362420
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>it worked before I upgraded my system to 18.09pre147850.2428f5dda13 (Jellyfish)

This seems to be a version between to batches of vim-related changes, and there was indeed a problem with gvim. Your issue is probably the same as https://github.com/NixOS/nixpkgs/issues/44440 (the vim one, GLX is probably another story).
