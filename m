From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sat, 01 Oct 2016 19:07:46 +0000
Message-ID: <19134.c250930925@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250930925
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does work in a VM, so something is wrong in my environment. Also, I noticed that in my broken environment, trying to switch input methods doesn't actually work. (The tray icon never changes.) I also notice there are lots of `/nix/store` paths in `$HOME/.cache/ibus/bus/registry` and many errors logged in `$HOME/.cache/ibus-table/debug.log`. What do you recommend?
