From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Mon, 25 Mar 2019 15:39:51 +0000
Message-ID: <58215.c476253223@nixpkgs.nixlore.dev>
In-Reply-To: <58215@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#issuecomment-476253223
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want the following new files by default?:

```
│ +etc
│ +etc/systemd
│ +etc/systemd/system
│ +etc/systemd/system/ninfod.service
│ +etc/systemd/system/rarpd@.service
│ +etc/systemd/system/rdisc@.service
│ +sbin
│ +share/locale
│ +share/locale/ja
│ +share/locale/ja/LC_MESSAGES
│ +share/locale/ja/LC_MESSAGES/iputils.mo
```

Possible alternatives: Don't build them by default or move them to other outputs.
