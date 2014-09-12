From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Improving ati_unfree support
Date: Fri, 12 Sep 2014 18:40:46 +0000
Message-ID: <3989.c55443774@nixpkgs.nixlore.dev>
In-Reply-To: <3989@nixpkgs.nixlore.dev>
References: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989#issuecomment-55443774
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So all I need to test your work is to use

```
services.xserver.videoDrivers = [ "ati_unfree" ];
```

right?

(I'm owning a Radeon 7850 and the current ati_unfree driver doesn't work for me...)
