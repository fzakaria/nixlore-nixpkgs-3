From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Wed, 22 Jan 2020 15:45:04 +0000
Message-ID: <78286.c577248470@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-577248470
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov can you provide more details, e.g. output from
```
journalctl | grep -C 10 systemd-sleep | tail -n 20
```

Did you check whether this information is related:
https://wiki.archlinux.org/index.php/Power_management/Suspend_and_hibernate#Instantaneous_wakeups_from_suspend
