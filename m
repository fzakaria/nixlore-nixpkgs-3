From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Fri, 19 Jan 2018 09:15:09 +0000
Message-ID: <33990.c358908862@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-358908862
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I can reproduce this on a scaleway machine. Reverting 77ce022 did not help. I'll try bisecting.

Update 2: OK, I'm very confused now. Removing the channel and building purely from the git repo works just fine.
