From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container doesn't have restart subcommand
Date: Wed, 06 Jul 2016 14:13:59 +0000
Message-ID: <16753.c230784176@nixpkgs.nixlore.dev>
In-Reply-To: <16753@nixpkgs.nixlore.dev>
References: <16753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16753#issuecomment-230784176
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to directly use `systemctl` as a workaround:

```
$ systemctl restart container@test
```
