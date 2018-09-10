From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow X and cli-only builds on Darwin
Date: Mon, 10 Sep 2018 19:54:09 +0000
Message-ID: <45988.c420038998@nixpkgs.nixlore.dev>
In-Reply-To: <45988@nixpkgs.nixlore.dev>
References: <45988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45988#issuecomment-420038998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45988&attempt_id=9f0bd511-42ba-44d6-927f-26b9eb5d27f4)

Attempted: emacs

Partial log (click to expand)
```
these paths will be fetched (42.42 MiB download, 151.52 MiB unpacked):
  /nix/store/5fw4i92cq8zdfvxcb04882pyvhpb9cfj-emacs-26.1
  /nix/store/llk4irv6aajfd2hgn3ss3np9dn4wsb0j-m17n-lib-1.8.0
  /nix/store/qg8rjxc6kldzv2fc1rsjb982ycwls1bn-libotf-0.9.16
  /nix/store/xfpfpzxw4nldpy2vp165p28xa06g2c9w-m17n-db-1.8.0
copying path '/nix/store/qg8rjxc6kldzv2fc1rsjb982ycwls1bn-libotf-0.9.16' from 'https://cache.nixos.org'...
copying path '/nix/store/xfpfpzxw4nldpy2vp165p28xa06g2c9w-m17n-db-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/llk4irv6aajfd2hgn3ss3np9dn4wsb0j-m17n-lib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5fw4i92cq8zdfvxcb04882pyvhpb9cfj-emacs-26.1' from 'https://cache.nixos.org'...
/nix/store/5fw4i92cq8zdfvxcb04882pyvhpb9cfj-emacs-26.1
```
