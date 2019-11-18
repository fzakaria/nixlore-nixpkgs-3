From: "epage" <epage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support `programs.bash.promptInit`
Date: Mon, 18 Nov 2019 17:12:40 +0000
Message-ID: <73698.c555114995@nixpkgs.nixlore.dev>
In-Reply-To: <73698@nixpkgs.nixlore.dev>
References: <73698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73698#issuecomment-555114995
X-GitHub-Login: epage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to implement this but first I wanted to check on an idea I had for implementing this.

I want to first refactor home-manager to structurally mirror `nixpkgs/nixos` so we can easily diff the two repos.  I'd then migrate configuration options over from `nixpkgs/nixos`, maintaining `home-manager`s defaults if they differ.  I then assume in `unstable` (and a 20.x), we could change the defaults to match `nixpkgs/nixos`.
