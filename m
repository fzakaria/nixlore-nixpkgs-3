From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist: 0.13.1 -> 0.14.0
Date: Sat, 14 Sep 2019 12:10:49 +0000
Message-ID: <68607.c531474684@nixpkgs.nixlore.dev>
In-Reply-To: <68607@nixpkgs.nixlore.dev>
References: <68607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68607#issuecomment-531474684
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks locally with the following error:

```
hash mismatch in fixed-output derivation '/nix/store/jaxr8z89ahfgk1sffv8j803npncs6ykc-todoist-0.14.0-go-modules':
  wanted: sha256:01dqw4x9rbi1kqrfygais0jzmbqxgzx298xy7f52z0npschpigiv
  got:    sha256:1nnp5ijz4n34gc97rar4wlvlbx21ndpjyb2mc6gxdk1wzx3mgswp
builder for '/nix/store/hz68z4jxkbzyny595sqzhv88xsqwmjxi-todoist-0.14.0-go-modules.drv' failed with exit code 1
```
