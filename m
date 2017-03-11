From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psi-plus: init at 0.16.572.639
Date: Sat, 11 Mar 2017 14:23:17 +0000
Message-ID: <23597.c285869709@nixpkgs.nixlore.dev>
In-Reply-To: <23597@nixpkgs.nixlore.dev>
References: <23597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23597#issuecomment-285869709
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej if you rebase it against master:

```
$ git fetch origin master # origin should point to github.com/Nixos/nixpkgs
$ git rebase --onto c3c69535aa9f18f611950655d2e8ffc82521943d HEAD~3 HEAD
```

You hopefully get the following build error:

https://dl.thalheim.io/TeqOuLNtYDwsHKxk-ry9FA/build.log
