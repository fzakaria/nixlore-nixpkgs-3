From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dwarf fortress 2014 (unstable) version
Date: Wed, 20 Aug 2014 23:35:09 +0000
Message-ID: <3357.c52860095@nixpkgs.nixlore.dev>
In-Reply-To: <3357@nixpkgs.nixlore.dev>
References: <3357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3357#issuecomment-52860095
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to bump the version to 40_09 and now it won't run for me. I get the following in the console:

```
libpng error: bad parameters to zlib
```

Followed by a popup saying

```
Tileset not found
Not found: data/art/curses_640x300.png
```

This looks similar to the issue here https://github.com/NixOS/nixpkgs/issues/710 but I was unable to find a way around it. @the-kenny do you have a working package for 40_09?
