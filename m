From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.12.0 -> 0.13.1
Date: Fri, 30 Aug 2019 12:24:15 +0000
Message-ID: <67712.c526581376@nixpkgs.nixlore.dev>
In-Reply-To: <67712@nixpkgs.nixlore.dev>
References: <67712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67712#issuecomment-526581376
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's supposed to look like this:
![image](https://user-images.githubusercontent.com/24027/64020264-2bb0f780-caff-11e9-861a-db83291ca926.png)

If you are using direnv, check with `echo $IN_NIX_SHELL` that you are indeed in a nix-shell.

On my side it seems to only work if I eval starship before direnv in my .bashrc. Otherwise direnv doesn't seem to work.

maybe related to https://github.com/starship/starship/pull/264 . I'll test later.
