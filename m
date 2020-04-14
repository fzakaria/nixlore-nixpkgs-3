From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Tue, 14 Apr 2020 09:49:19 +0000
Message-ID: <84522.c613340565@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-613340565
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch error work nginx unit:
```
2020/04/14 12:16:58 [alert] 3819#3819 clone() failed while creating ""php-72-roundcube" application" (1: Operation not permitted)
2020/04/14 12:16:58 [warn] 3824#3824 failed to start application "php-72-roundcube"
2020/04/14 12:16:58 [alert] 3824#3824 failed to apply new conf
```
