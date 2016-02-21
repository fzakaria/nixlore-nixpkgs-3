From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.19.6 -> 0.19.7
Date: Sun, 21 Feb 2016 08:26:38 +0000
Message-ID: <13145.c186775091@nixpkgs.nixlore.dev>
In-Reply-To: <13145@nixpkgs.nixlore.dev>
References: <13145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13145#issuecomment-186775091
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it seems not detected, as it's not in closure and log says:

```
checking whether included libxml is requested... no
checking for libxml... no
checking whether to use the included libxml... yes
```
