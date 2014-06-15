From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix steam on x86_64
Date: Sun, 15 Jun 2014 18:59:57 +0000
Message-ID: <2355.c46124396@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355#issuecomment-46124396
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@totxo:~]# init-steam-chrootenv 
mkdir: no s’ha pogut crear el directori «/run/chrootenv/steam/etc/fonts»: File exists
```

The fonts dir is already a simlink to sw/etc/fonts
