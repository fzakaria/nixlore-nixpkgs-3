From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Thu, 30 Mar 2017 02:13:10 +0000
Message-ID: <23034.c290281653@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-290281653
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjg1 that's unfortunate.  Are you by any chance using:

```
steam = pkgs.steam.override {
        newStdcpp = true;
      };
```

I needed that for mesa, I think, so I've been doing all my testing with it for a while now.  I'm just curious if it makes a difference for this.  Also, could you post a stack trace if you can get one?  At least it's a free game, so I'll be able to test it when I get some time.
