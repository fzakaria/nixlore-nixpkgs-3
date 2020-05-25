From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch systemd-nspawn to check /etc/localtime against /etc/zoneinfo instead of /usr/share/zoneinfo
Date: Mon, 25 May 2020 16:40:36 +0000
Message-ID: <88852.c633647290@nixpkgs.nixlore.dev>
In-Reply-To: <88852@nixpkgs.nixlore.dev>
References: <88852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88852#issuecomment-633647290
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ls -l /etc/localtime
lrwxrwxrwx 1 root root 27 May 25 17:02 /etc/localtime -> /etc/zoneinfo/Europe/Berlin
```

Can you check with unstable?
