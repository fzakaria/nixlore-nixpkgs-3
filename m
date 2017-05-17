From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 19:59:06 +0000
Message-ID: <25838.c302214793@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302214793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I that this at some point:

```
$ echo $GTK_DATA_PREFIX                        
/run/current-system/sw
```
