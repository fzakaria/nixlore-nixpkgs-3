From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (legacy) gstreamer: fetch archive with httpS instead of http
Date: Mon, 21 Aug 2017 18:31:18 +0000
Message-ID: <28358.c323818203@nixpkgs.nixlore.dev>
In-Reply-To: <28358@nixpkgs.nixlore.dev>
References: <28358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28358#issuecomment-323818203
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm It's true but incomplete. ```meta.homepage``` is used as URL prefix.

```
urls =
      [ "${meta.homepage}/src/gstreamer/${name}.tar.xz"
        "mirror://gentoo/distfiles/${name}.tar.xz"
      ];
```

IMHO it seems more important to express this impact as PR title than homepage impact.
