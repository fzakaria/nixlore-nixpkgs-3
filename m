From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchbay: init at 8.1.0
Date: Mon, 17 Feb 2020 18:33:52 +0000
Message-ID: <80359.c587114616@nixpkgs.nixlore.dev>
In-Reply-To: <80359@nixpkgs.nixlore.dev>
References: <80359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80359#issuecomment-587114616
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this out, it shows a segfault but then the app works well? :man_shrugging: 

```
[nix-shell:~/.cache/nixpkgs-review/pr-80359-2]$ results/ssb-patchbay/bin/ssb-patchbay
/nix/store/ff13hdsccj1cic0a64x21sdkp54gzarf-ssb-patchbay-extracted/AppRun: line 101: 10384 Segmentation fault      (core dumped) pidof appimaged 2> /dev/null
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
# AHOY: (main)     starting UI
friends hops: 2
# AHOY: (ui)       SENDING  >> ahoy:step
# AHOY: (main)     clearing UI
# ---------------
# AHOY: (main)     starting Server
# AHOY: (main)     starting UI
ssb-friends: stream legacy api used
STARTING Patchbay UI
```
