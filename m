From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add patch for basic wayland support
Date: Mon, 27 Jan 2020 22:19:39 +0000
Message-ID: <69643.c578982724@nixpkgs.nixlore.dev>
In-Reply-To: <69643@nixpkgs.nixlore.dev>
References: <69643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69643#issuecomment-578982724
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t get any errors. I’ve tried it with termite and weston-terminal and verified pass is using wl-clipboard with WAYLAND_DEBUG=1. 

It seems like it’s copying to the wrong clipboard. I’ve been looking at the diff of ‘ WAYLAND_DEBUG=1 pass -c...’ vs ‘ WAYLAND_DEBUG=1 wl-copy ...’ but I don’t understand the log format enough to make any sense of it yet.
