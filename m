From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Thu, 12 Dec 2019 16:08:39 +0000
Message-ID: <75247.c565072480@nixpkgs.nixlore.dev>
In-Reply-To: <75247@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#issuecomment-565072480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I have just found your PR about adding Sway to dislpay managers :

```
    # To make a Sway session available if a display manager like SDDM is enabled:
    services.xserver.displayManager.extraSessionFilePackages = [ swayJoined ];
```

I believe it will be impacted by this PR (if merged). Do you want to merge yours first then let me rebase mine or the other way around ?
