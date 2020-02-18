From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] Backport riot updates
Date: Tue, 18 Feb 2020 01:55:55 +0000
Message-ID: <80394.c587236807@nixpkgs.nixlore.dev>
In-Reply-To: <80394@nixpkgs.nixlore.dev>
References: <80394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80394#issuecomment-587236807
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a segfault trying to open links 
```
/run/current-system/sw/bin/xdg-open: line 650: 32519 Segmentation fault      (core dumped) gio open "$1"
```
