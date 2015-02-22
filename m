From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added config options for systemd-coredump functionality.
Date: Sun, 22 Feb 2015 14:42:25 +0000
Message-ID: <6168.c75438389@nixpkgs.nixlore.dev>
In-Reply-To: <6168@nixpkgs.nixlore.dev>
References: <6168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6168#issuecomment-75438389
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, since coredump support is on by default, we don't need "--enable-coredump". (I think it is impractical to be explicit about _all_ configure flags, so better take advantage of some defaults.)

I don't have strong feelings about that flag, but if you split this PR in two commits, one for the nixos options and one for the "--enable-coredump" flag, we can merge the nixos part quicker (no need to go via staging).
