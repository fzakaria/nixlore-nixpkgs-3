From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase GUI shouldn't check hardcoded /keybase mountpoint
Date: Wed, 04 Apr 2018 07:38:24 +0000
Message-ID: <31261.c378509362@nixpkgs.nixlore.dev>
In-Reply-To: <31261@nixpkgs.nixlore.dev>
References: <31261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31261#issuecomment-378509362
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, unless Keybase GUI knows to look for ~/keybase, or is configurable once inside the application itself, the GUI wouldn't know where to look.  Wouldn't we need to specify the mountpoint location to the application somewhere before we update the check to reference the value of `services.kbfs.mountPoint` ?
