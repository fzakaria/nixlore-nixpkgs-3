From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3.20 Limited User Management Functionality
Date: Thu, 11 Aug 2016 00:51:37 +0000
Message-ID: <17646.c239048077@nixpkgs.nixlore.dev>
In-Reply-To: <17646@nixpkgs.nixlore.dev>
References: <17646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17646#issuecomment-239048077
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User name change failed because of this error

```
(gnome-control-center:16443): AccountsService-WARNING **: SetRealName call failed: GDBus.Error:org.freedesktop.Accounts.Error.Failed: running '/usr/sbin/usermod' failed: Failed to execute child process "/usr/sbin/usermod" (No such file or directory)
```
