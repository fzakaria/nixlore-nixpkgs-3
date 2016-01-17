From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] WIP: initial packages for LXQt 0.9.0, a light-weight desktop
Date: Sun, 17 Jan 2016 16:48:44 +0000
Message-ID: <7890.c172349009@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890#issuecomment-172349009
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried building acbanking and could not identify any problems:

```
-> % ./result/bin/aqbanking-cli versions                                             ~/dev/nixpkgs
Versions:
 AqBanking-CLI: 5.5.1
 Gwenhywfar   : 4.13.1.0
 AqBanking    : 5.5.1.0
```

Could you open an issue for this with more information and also give more detail on other failures or bugs in order to help fix them.
