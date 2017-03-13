From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad recompile fails
Date: Mon, 13 Mar 2017 22:16:49 +0000
Message-ID: <23849.c286261104@nixpkgs.nixlore.dev>
In-Reply-To: <23849@nixpkgs.nixlore.dev>
References: <23849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23849#issuecomment-286261104
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may just need contrib and extras. Try adding the following:

```
      windowManager.xmonad = {
        enable = true;
        enableContribAndExtras = true;
      };
```

Edit: Beat by a couple of seconds :D
