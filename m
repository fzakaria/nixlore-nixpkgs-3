From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to download package nerdfonts
Date: Thu, 13 Feb 2020 22:29:28 +0000
Message-ID: <75606.c586003577@nixpkgs.nixlore.dev>
In-Reply-To: <75606@nixpkgs.nixlore.dev>
References: <75606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75606#issuecomment-586003577
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command
```console
$ nix-prefetch-url file:///path/to/your/file --unpack --name source
```
may work, I haven't tried.
