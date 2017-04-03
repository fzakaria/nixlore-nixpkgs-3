From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail: Error: cannot establish communication with the parent, exiting...
Date: Mon, 03 Apr 2017 11:56:55 +0000
Message-ID: <24542.c291122173@nixpkgs.nixlore.dev>
In-Reply-To: <24542@nixpkgs.nixlore.dev>
References: <24542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24542#issuecomment-291122173
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be caused by https://github.com/netblue30/firejail/issues/1098 . Does the same occur with `firejail --noprofile --whitelist=~/.nix-profile`, and not with `firejail --noprofile`?
