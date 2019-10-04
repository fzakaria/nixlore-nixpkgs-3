From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 04 Oct 2019 00:54:59 +0000
Message-ID: <70357.c538184989@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-538184989
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so no idea why, but that does seem to be fixed by using vt7:
```
reloading the following units: dbus.service
```
