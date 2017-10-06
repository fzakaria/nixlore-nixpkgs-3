From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: wrap to ensure needed utilities are available
Date: Fri, 06 Oct 2017 14:13:42 +0000
Message-ID: <30103.c334766914@nixpkgs.nixlore.dev>
In-Reply-To: <30103@nixpkgs.nixlore.dev>
References: <30103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30103#issuecomment-334766914
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure! But that's what it already does so I figured that was intentional:

```
$ nix-shell -p lsb-release --run "lsb_release -a"
LSB Version:	n/a
Distributor ID:	n/a
Description:	(none)
Release:	n/a
Codename:	n/a
```

Maybe it needs to be N/A for reproducibility?
