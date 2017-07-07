From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: 1.4 (NEW) (WIP)
Date: Fri, 07 Jul 2017 09:14:40 +0000
Message-ID: <11626.c313630857@nixpkgs.nixlore.dev>
In-Reply-To: <11626@nixpkgs.nixlore.dev>
References: <11626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11626#issuecomment-313630857
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, that's exactly what I was looking for. Your first suggestion worked for me

```
command=/nix/store/d96v4327c2jr41prylp6hq42n6dlwch7-i3blocks-1.4/libexec/i3blocks/$BLOCK_NAME. 
```
