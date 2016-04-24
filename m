From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two slashes in URL which should be one slash
Date: Sun, 24 Apr 2016 14:53:49 +0000
Message-ID: <14948.c213977847@nixpkgs.nixlore.dev>
In-Reply-To: <14948@nixpkgs.nixlore.dev>
References: <14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14948#issuecomment-213977847
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the problem, exactly? Doing `head + '/' + tail` is a simple method of ensuring that the result is usable, checking whether `head` contains a trailing slash seems like a waste of time to me.

Anyway, this is a Nix issue, not a nixpkgs issue.
