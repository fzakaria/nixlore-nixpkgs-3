From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow X and cli-only builds on Darwin
Date: Mon, 10 Sep 2018 19:53:55 +0000
Message-ID: <45988.c420038910@nixpkgs.nixlore.dev>
In-Reply-To: <45988@nixpkgs.nixlore.dev>
References: <45988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45988#issuecomment-420038910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45988&attempt_id=041bbb43-58e0-4d87-837f-d86cc7f1c279)

Attempted: emacs

Partial log (click to expand)
```
these paths will be fetched (44.23 MiB download, 146.18 MiB unpacked):
  /nix/store/1y30l3jnr6rd0l78x3jmmpns0r05l6yb-apple-framework-GSS
  /nix/store/6ij4vgw7macqcbjss1py68xwmyghawh2-emacs-26.1
copying path '/nix/store/1y30l3jnr6rd0l78x3jmmpns0r05l6yb-apple-framework-GSS' from 'https://cache.nixos.org'...
copying path '/nix/store/6ij4vgw7macqcbjss1py68xwmyghawh2-emacs-26.1' from 'https://cache.nixos.org'...
/nix/store/6ij4vgw7macqcbjss1py68xwmyghawh2-emacs-26.1
```
