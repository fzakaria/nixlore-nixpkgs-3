From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peepdf: init at 0.4.2
Date: Sun, 03 May 2020 21:05:11 +0000
Message-ID: <69324.c623182068@nixpkgs.nixlore.dev>
In-Reply-To: <69324@nixpkgs.nixlore.dev>
References: <69324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69324#issuecomment-623182068
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it, still builds and seems to work fine.
However, the program mentions at runtime that:

```
Warning: PyV8 is not installed!!
Warning: pylibemu is not installed!!
```

So it would be nice if we added those dependencies to enable full functionality.

@offlinehacker do you want to continue to be listed as maintainer or do you want to step in @snicket2100?

I can't push to your branch @offlinehacker.
