From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: allow `dm-tool lock` to work properly
Date: Sun, 13 Dec 2015 19:30:32 +0000
Message-ID: <11686.c164289617@nixpkgs.nixlore.dev>
In-Reply-To: <11686@nixpkgs.nixlore.dev>
References: <11686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11686#issuecomment-164289617
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably worth saying that `dm-tool lock` [doesn't, by itself, lock the screen](https://bugs.launchpad.net/ubuntu/+source/lxsession/+bug/1205384) so there's still more work to be done after this PR.
