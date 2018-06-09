From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: init
Date: Sat, 09 Jun 2018 17:19:07 +0000
Message-ID: <39767.c395985178@nixpkgs.nixlore.dev>
In-Reply-To: <39767@nixpkgs.nixlore.dev>
References: <39767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39767#issuecomment-395985178
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg  Thanks for the suggestion, but it seems like dnsdist is not starting anymore with this option.

```
dnsdist[24952]: Configuration '/nix/store/wv3jxr8w6b8g7g6aknncrddjamid2s68-dnsdist.conf' OK!
dnsdist[24952]: Configuration '/nix/store/wv3jxr8w6b8g7g6aknncrddjamid2s68-dnsdist.conf' OK!
dnsdist[24953]: Added downstream server 192.168.1.2:53
dnsdist[24953]: Fatal error: binding socket to 127.0.0.1:53: Permission denied
```

With the module here, everything works.
