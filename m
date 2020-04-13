From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some programs ignoring my gtk theme
Date: Mon, 13 Apr 2020 22:05:58 +0000
Message-ID: <85135.c613120739@nixpkgs.nixlore.dev>
In-Reply-To: <85135@nixpkgs.nixlore.dev>
References: <85135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85135#issuecomment-613120739
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test it with:

```
env GTK_THEME=Adwaita:dark transmission-remote-gtk
```
