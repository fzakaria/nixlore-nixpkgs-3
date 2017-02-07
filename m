From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Tue, 07 Feb 2017 13:03:16 +0000
Message-ID: <22503.c277993051@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-277993051
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW,

```
drwxr-sr-x+ 1 root systemd-journal      64 Sep 11  2015 journal
```

So indeed, it seems that tmpfiles has failed to set permissions up correctly for you.
