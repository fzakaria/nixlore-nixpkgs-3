From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draftsight: 2018SP2 -> 2019SP0
Date: Sat, 10 Aug 2019 08:14:39 +0000
Message-ID: <65065.c520129417@nixpkgs.nixlore.dev>
In-Reply-To: <65065@nixpkgs.nixlore.dev>
References: <65065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65065#issuecomment-520129417
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace can you please assist with this package? It fails with following:

```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
```

I did try to wrap it around with ``QT_PLUGIN_PATH`` and moving it to LibsForQT5's mkDerivation, but I cannot make it work. Do you mind looking at it?
