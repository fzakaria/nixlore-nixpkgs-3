From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Wed, 24 Jun 2026 19:44:21 +0000
Message-ID: <15162.c4793021378@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-4793021378
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wpa_supplicant` shows the only drivers available are:

```
nl80211
wext
wired
macsec_linux
```

With both apple and nixpkgs discontinuing support for x86_64-darwin, it would be great if we added the necessary wifi drivers so that this is no longer an issue.
