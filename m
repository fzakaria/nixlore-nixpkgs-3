From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 09:02:07 +0000
Message-ID: <17083.c233572547@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233572547
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@joachifm `gd` on linux gives all outputs, `gd.all` does work on darwin, any ideas why the behaviour is different there?~~

After using `nix-prefetch-url` the error disappears, since that file now exists in my `/nix/store`, I expect that's the reason why @acowley did not notice the issue.
