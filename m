From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx not detecting the fcitx-anthy plugin
Date: Sat, 18 Oct 2014 10:25:29 +0000
Message-ID: <4550.c59606457@nixpkgs.nixlore.dev>
In-Reply-To: <4550@nixpkgs.nixlore.dev>
References: <4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4550#issuecomment-59606457
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you try `FCITXDIR`? It does works for me :)

`fcitx` will search its addons in the environment variable `FCITXDIR`.
