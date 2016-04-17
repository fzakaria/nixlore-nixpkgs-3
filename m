From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Sun, 17 Apr 2016 18:43:38 +0000
Message-ID: <14778.c211078376@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-211078376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I was the one who originally created the tmpOnTmpfs option. I just wanted a convient boolean rather than having to consult the mount man page for tmpfs options and define a mount outside of hardware-configuration.nix.

I am totally ok with taking this out of systemd's hands.
