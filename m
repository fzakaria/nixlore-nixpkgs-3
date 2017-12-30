From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Sat, 30 Dec 2017 01:26:17 +0000
Message-ID: <31384.c354519974@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-354519974
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this here in case it helps someone in the future:

Just encountered this, using latest 17.09 or master didn't (seem to) help... until I, inspired by comment above, decided to nuke the package directory:

```
$ rm ~/.local/share/Steam/package/*
```

This seems "safe" but I'm not familiar enough with Steam to be confident in recommending it O:).

I was multi-tasking a bit at the time--and scrambling to get steam working again while friend is waiting on me... so it's possible this was only necessary because of a mistake on my part :P.

GLHF!
