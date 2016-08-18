From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: use your own packages
Date: Thu, 18 Aug 2016 21:51:02 +0000
Message-ID: <17748.c240868405@nixpkgs.nixlore.dev>
In-Reply-To: <17748@nixpkgs.nixlore.dev>
References: <17748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17748#issuecomment-240868405
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat .
Unfortunately I cannot get your example working.

```
value is a path while a set was expected
```

Is it possible to merge a path and a set? The path is loaded into the store but I didn't know you could add attributes like this.
