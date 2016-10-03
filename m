From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.time manpage broken
Date: Mon, 03 Oct 2016 20:14:31 +0000
Message-ID: <18986.c251213522@nixpkgs.nixlore.dev>
In-Reply-To: <18986@nixpkgs.nixlore.dev>
References: <18986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18986#issuecomment-251213522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use groff directly, it renders correctly:

```
gzip -cd /nix/store/43icf5nc2yvcbxbq5814vnjnfbrgi806-systemd-231-man/share/man/man7/systemd.time.7.gz | groff -man -Tascii|less
```
