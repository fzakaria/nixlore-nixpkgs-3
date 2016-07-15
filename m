From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice build is broken (test failure)
Date: Fri, 15 Jul 2016 23:16:40 +0000
Message-ID: <16991.c233090632@nixpkgs.nixlore.dev>
In-Reply-To: <16991@nixpkgs.nixlore.dev>
References: <16991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16991#issuecomment-233090632
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically:

```
$ nix-build -A libreoffice
/nix/store/xf3b0z0vr5hzkx9n8hqpa15pdhw7bl1l-libreoffice-5.0.6.3
(success)
```

On 64-bit NixOS, i5 CPU at nixpkgs 1b0e82d6ff86e4f9f072a16a71d443c2bea75633 (two commits ahead of your fix).
