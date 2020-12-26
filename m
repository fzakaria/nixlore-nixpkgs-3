From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Sat, 26 Dec 2020 22:02:56 +0000
Message-ID: <53852.c751400520@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-751400520
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package a Django app, and need to make its `/static/` subdir (which is in `/var`, not in the nix store) world-readable recursively so that nginx can read it.

How do I do that with `systemd-tmpfiles`?
