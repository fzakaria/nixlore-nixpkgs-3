From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve thunar/thunarx.
Date: Fri, 18 Sep 2015 07:20:14 +0000
Message-ID: <9908.c141368323@nixpkgs.nixlore.dev>
In-Reply-To: <9908@nixpkgs.nixlore.dev>
References: <9908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9908#issuecomment-141368323
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently use nixos to set my environement in the following way.

```
environment.variables.THUNARX_DIRECTORY = "/run/current-system/sw/lib/thunarx-2";
```

`thunar-dropbox-plugin` is now loaded as expected (this is a new plugin yet un-merged upstream).
