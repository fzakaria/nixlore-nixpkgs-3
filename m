From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Sun, 09 May 2021 11:24:06 +0000
Message-ID: <23912.c835785966@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-835785966
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy Where is the RuntimeDirectory located? I thought that should be `/tmp`, which on my system is pretty big:
```
✦ ×  df -h /tmp
Filesystem                                              Size  Used Avail Use% Mounted on
/dev/disk/by-uuid/8dcfb3f0-4dba-4c32-af96-84024706ff76  472G  128G  321G  29% /
```

I'll try to add that option to my config, not sure I fully understand what it does though, is it documented in more detail somewhere?_
