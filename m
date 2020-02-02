From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Sun, 02 Feb 2020 06:23:17 +0000
Message-ID: <76615.c581103554@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-581103554
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to guess

> Also getting this on 19.09. Look related to this:
> 
> https://www.reddit.com/r/kde/comments/bp2r8h/cant_install_look_and_feel_themes/

According to that link rolling back to `frameworkintegration-5.57.0-1` fixed the issue.

I have the bug on current nixos unstable in 20.03pre which uses framework-integration-5.64.0 and the other user would have framework-integration-5.61.0 it appears.

If I knew how to write the overlay right now I'd make one to use the older version recommended as working from that reddit thread:

```
https://archive.archlinux.org/packages/f/frameworkintegration/frameworkintegration-5.57.0-1-x86_64.pkg.tar.xz
```

Maybe I'll get time to try again later.
