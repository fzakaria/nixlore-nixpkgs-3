From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package mcomix3
Date: Tue, 24 Nov 2020 11:50:36 +0000
Message-ID: <75028.c732899785@nixpkgs.nixlore.dev>
In-Reply-To: <75028@nixpkgs.nixlore.dev>
References: <75028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75028#issuecomment-732899785
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chute! I forgot to `wrapGAppsHook` it, that was the problem. I think, I have it working now, but need help polishing, seeing this would be my first contribution.

Edit: Well, not quite, it's starting now, but in some dialogs, I get a crash with `(.comix-wrapped:34530): GLib-GIO-ERROR **: 13:58:20.170: No GSettings schemas are installed on the system`, which I remember seeing somewhere in the nix manual FAQ.
