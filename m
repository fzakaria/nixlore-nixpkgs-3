From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataract: init at 1.1.0 and HEAD
Date: Wed, 21 Dec 2016 07:55:44 +0000
Message-ID: <21307.c268459213@nixpkgs.nixlore.dev>
In-Reply-To: <21307@nixpkgs.nixlore.dev>
References: <21307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21307#issuecomment-268459213
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `cataract` fails with the following error:

```
exporting git://git.bzatek.net/cataract (rev v1.1.0) into /nix/store/zdyl24qgnd7br65i304yxrs3d9z03kqq-cataract
Bad commit hash or bad reference.
```

However, `cataract-head` builds fine on darwin.
