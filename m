From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp has wrong permissions on install
Date: Wed, 09 Aug 2017 00:55:53 +0000
Message-ID: <22413.c321122043@nixpkgs.nixlore.dev>
In-Reply-To: <22413@nixpkgs.nixlore.dev>
References: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413#issuecomment-321122043
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this in images I'm building on a recent nixpkgs from a few days ago. Not sure if it's related, but I'm getting:

```
[root@hostname:~]# ls -ld /tmp/
drwxr-xr-t 12 root root 4096 Aug  8 20:52 /tmp/    
```

@globin could this be related to tmpfiles stuff repermissioning the `/tmp` on the image?
