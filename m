From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 21:08:58 +0000
Message-ID: <25838.c302232328@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302232328
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is actually the same as the system-path package:

```
$ ls -al /run/current-system/sw
lrwxrwxrwx 1 root root 55 Jan  1  1970 /run/current-system/sw -> /nix/store/rqgbn2syh1d5av1kb4sl5dkdsi7zmizh-system-path/
```
