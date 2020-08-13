From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pencil does not start due to "pango: Harfbuzz version too old"
Date: Thu, 13 Aug 2020 21:24:10 +0000
Message-ID: <76403.c673717863@nixpkgs.nixlore.dev>
In-Reply-To: <76403@nixpkgs.nixlore.dev>
References: <76403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76403#issuecomment-673717863
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing now as pencil works on both nixos-20.03 (tested at b50d55871fb7de1e5791bbd56738ff20f4d15f2c) and master (6127d1e117dfb7c85f216435f3a4378368b2966a).

For the record, this is the terminal output on master (same as on nixos-20.03):

```
$ ./result/bin/pencil 
Hardware acceleration disabled for Linux.
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Background web-printer started.
Shortcut main service started.
Shortcut: Super+F12 registered
RENDERER started.
```
