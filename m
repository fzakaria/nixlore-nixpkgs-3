From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtv: 1.14.1 -> 1.15.1
Date: Sun, 30 Apr 2017 09:38:48 +0000
Message-ID: <25207.c298222092@nixpkgs.nixlore.dev>
In-Reply-To: <25207@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207#issuecomment-298222092
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, rtv 1.15.1 is broken on the latest unstable for me, it says
```
$ nix-shell -p rtv
error: multidict-2.1.4 not supported for interpreter python2.7
(use ‘--show-trace’ to show detailed location information)
```
Maybe related to changes done in this pr?
