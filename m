From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Sun, 09 May 2021 20:34:04 +0000
Message-ID: <23912.c835882379@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-835882379
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry i made mistake in my post when i mentioned `/tmp` because its really not that one

on my system it's 
```
tmpfs            20G   68K   10G   1% /run/user/1000
```

You can look up systemd documentation for RuntimeDirectory
