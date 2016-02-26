From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorepeat module: init
Date: Fri, 26 Feb 2016 17:46:43 +0000
Message-ID: <13474.c189388976@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474#issuecomment-189388976
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively I think that the xorg configuration could be generated with:

```
inputClassSection = ''                                                  
   Option "AutoRepeat" "500 25"
'';
```

It would be nice to understand why `xset r` and `setkbdmap` are reset.
