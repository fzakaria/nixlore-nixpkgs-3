From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 11.2.202.577 -> 11.2.202.616
Date: Fri, 08 Apr 2016 13:26:00 +0000
Message-ID: <14535.c207431714@nixpkgs.nixlore.dev>
In-Reply-To: <14535@nixpkgs.nixlore.dev>
References: <14535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14535#issuecomment-207431714
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks 32-bit version `pkgsi686Linux.flashplayer`:

```
tar: option requires an argument -- 'f'
Try 'tar --help' or 'tar --usage' for more information.
```

Also `flashplayer-standalone` is broken.
