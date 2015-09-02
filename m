From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Wed, 02 Sep 2015 21:31:30 +0000
Message-ID: <6366.c137250641@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-137250641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I put `kde5.okular` into my `systemPackages`, but I'm still getting:

```
$ okular --version
Qt: 4.8.7
KDE Development Platform: 4.14.10
Okular: 0.22.2
```

No other okular is in $PATH or in the current system. Is that some ugly plugin-caching issue? I tried looking into [wiki](https://nixos.org/wiki/KDE) for hints, but I see none. EDIT: the `realpath` really is `okular-15.04.3`.
