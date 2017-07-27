From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: init at 1.8
Date: Thu, 27 Jul 2017 07:29:11 +0000
Message-ID: <26920.c318282284@nixpkgs.nixlore.dev>
In-Reply-To: <26920@nixpkgs.nixlore.dev>
References: <26920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26920#issuecomment-318282284
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin
```
In file included from act_dedupefiles.c:4:

./jdupes.h:23:10: fatal error: 'linux/btrfs.h' file not found

#include <linux/btrfs.h>

         ^~~~~~~~~~~~~~~

1 error generated.
```
