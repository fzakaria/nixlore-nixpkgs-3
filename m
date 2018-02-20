From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Tue, 20 Feb 2018 23:04:02 +0000
Message-ID: <24717.c367152263@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-367152263
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a simple instruction I can follow to get the tmux manpage right now?

This is very ad-hoc, but should do the trick:

```console
$ man $(nix-store -r /nix/store/iw9s784ydbgvr3rfhr6zhmvjkj062h70-tmux-2.6-man)/share/man/man1/tmux.1.gz
```
