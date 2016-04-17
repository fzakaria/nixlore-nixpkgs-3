From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce MariaDB size
Date: Sun, 17 Apr 2016 15:28:49 +0000
Message-ID: <7114.c211044124@nixpkgs.nixlore.dev>
In-Reply-To: <7114@nixpkgs.nixlore.dev>
References: <7114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7114#issuecomment-211044124
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as the size is now acceptable:

```
$ cd nixpkgs
$ nix-build . -A mariadb
$ du -shL result
135M    result
```
