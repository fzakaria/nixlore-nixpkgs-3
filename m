From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change system date
Date: Fri, 29 Mar 2019 22:53:59 +0000
Message-ID: <58555.c478173079@nixpkgs.nixlore.dev>
In-Reply-To: <58555@nixpkgs.nixlore.dev>
References: <58555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58555#issuecomment-478173079
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemctl stop systemd-timesyncd.service
date --set="10:00:00"
```
seems to work for me.
