From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Wed, 07 Sep 2016 19:45:23 +0000
Message-ID: <18390.c245394597@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-245394597
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it does not. Only after "big" rebuilds.

```
rasen@Larry ~/d/c/nixpkgs> sudo systemctl list-timers --all
NEXT                          LEFT     LAST                          PASSED    UNIT                         ACTIVATES
Thu 2016-09-08 22:32:29 EEST  23h left Wed 2016-09-07 22:32:29 EEST  12min ago systemd-tmpfiles-clean.timer systemd-tmpfiles-clean.service

1 timers listed.
```

(nothing unusual)
