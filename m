From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Tue, 10 Apr 2018 19:07:51 +0000
Message-ID: <38636.c380213873@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380213873
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into this a little bit, the location of the perl libs has moved so the wrappers are not pointing to the right location.

```
/nix/store/nkcj1l3cbx3p0ahiy2cc7qbl5d8hqwky-git-2.17.0/share/perl5/Git.pm
/nix/store/d8v4fffbczasazfvr561dwcyk5xbyz3p-git-2.16.2/lib/perl5/site_perl/5.24.3/Git.pm
```
