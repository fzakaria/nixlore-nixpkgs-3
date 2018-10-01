From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Mon, 01 Oct 2018 17:23:19 +0000
Message-ID: <47241.c425991274@nixpkgs.nixlore.dev>
In-Reply-To: <47241@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#issuecomment-425991274
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe
```
You are trying to map "localhost" to address 127.0.0.2, but "localhost" must resolve
to 127.0.0.1 or ::1 only. Override environment.etc."hosts" and use /etc/hosts format if
you really want to do this.
```
