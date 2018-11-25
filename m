From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Sun, 25 Nov 2018 10:47:19 +0000
Message-ID: <49809.c441431146@nixpkgs.nixlore.dev>
In-Reply-To: <49809@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#issuecomment-441431146
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Nov 25, 2018 at 02:11:49AM -0800, Robert Schütz wrote:

> Adding a release note certainly is. But if we don't allow `"proxy"`, then there's no need for a warning.
> 

Just custom error ("proxy" is not allowed now, use "rspamd_proxy") can
be useful for upgrading.  Our upgrade process allow this, because system
never become in middle-aka-broken state.
