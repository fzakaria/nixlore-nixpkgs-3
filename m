From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.03/18.09 user-runtime-dir failure leaves system in bad state
Date: Fri, 28 Sep 2018 09:33:15 +0000
Message-ID: <47387.c425379760@nixpkgs.nixlore.dev>
In-Reply-To: <47387@nixpkgs.nixlore.dev>
References: <47387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47387#issuecomment-425379760
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
● user-runtime-dir@1000.service - /run/user/1000 mount wrapper
   Loaded: loaded (/nix/store/wpcfjs9wn6nq1fy8hma177dqd3p6813h-systemd-239/example/systemd/system/user-runtime-dir@.service; static; vendor preset: enabled)
 ```
Hm, why is it a unit with `example` in the file path?
