From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[20.03]_gpgconf_=E2=80=93_gpg-agent.conf_not_respected?=
Date: Sat, 11 Apr 2020 07:07:44 +0000
Message-ID: <81784.c612351092@nixpkgs.nixlore.dev>
In-Reply-To: <81784@nixpkgs.nixlore.dev>
References: <81784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81784#issuecomment-612351092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I query via `gpgconf`, I also see the overidden value:
```
gpgconf --list-options gpg-agent  | grep 601
default-cache-ttl:24:0:expire cached PINs after N seconds:3:3:N:600::601
```

Can you explain what exactly doesn't work with your setup? I can't reproduce…
