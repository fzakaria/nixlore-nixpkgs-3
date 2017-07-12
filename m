From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken because mirrors are down
Date: Wed, 12 Jul 2017 03:00:34 +0000
Message-ID: <24683.c314631069@nixpkgs.nixlore.dev>
In-Reply-To: <24683@nixpkgs.nixlore.dev>
References: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-314631069
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero Here's a workaround I've ended up using, just add the following entry to `/etc/hosts`:
```
146.185.144.154	lipa.ms.mff.cuni.cz
```

Thanks to @veprbl for hosting this.
