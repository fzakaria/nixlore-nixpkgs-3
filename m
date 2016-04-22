From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 02:59:03 +0000
Message-ID: <14883.c213222914@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213222914
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rmmod will not remove unused, dependent modules that were used. In short, modprobe does dependency checking like a package manager.
```

I'll swap it.
