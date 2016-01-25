From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postfix broken in https://nixos.org/channels/nixos-unstable
Date: Mon, 25 Jan 2016 12:08:16 +0000
Message-ID: <12605.c174486880@nixpkgs.nixlore.dev>
In-Reply-To: <12605@nixpkgs.nixlore.dev>
References: <12605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12605#issuecomment-174486880
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@odyssey:~]# nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

[root@odyssey:~]# nixos-rebuild switch --upgrade
...
[root@odyssey:~]#
```

```
[otwieracz@odyssey:~]$ which sendmail
/var/setuid-wrappers/sendmail

[otwieracz@odyssey:~]$ sendmail
sendmail: fatal: open /etc/postfix/main.cf: Permission denied
```
