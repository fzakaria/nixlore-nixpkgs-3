From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Tue, 31 Mar 2020 08:41:45 +0000
Message-ID: <82711.c606484400@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#issuecomment-606484400
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea if that's correct or not. I propose reaching out to @joachifm and @delroth, authors of `nixos/modules/config/malloc.nix`.

Also, will this all still be necessary when a version of mysql supporting latest jemalloc is released?
