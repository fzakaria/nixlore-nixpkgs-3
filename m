From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pidgin wrapper and a patch to look for plugins
Date: Sat, 18 Oct 2014 19:49:43 +0000
Message-ID: <4577.c59627254@nixpkgs.nixlore.dev>
In-Reply-To: <4577@nixpkgs.nixlore.dev>
References: <4577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4577#issuecomment-59627254
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://developer.pidgin.im/ticket/16402
I've tested this more extensively, this indeed fixes things (and doesn't segfault without this variable ^_^).
