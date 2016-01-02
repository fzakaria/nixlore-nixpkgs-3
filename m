From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 3.2.3 -> 3.3.1
Date: Sat, 02 Jan 2016 17:37:58 +0000
Message-ID: <12073.c168411697@nixpkgs.nixlore.dev>
In-Reply-To: <12073@nixpkgs.nixlore.dev>
References: <12073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12073#issuecomment-168411697
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, did you try building it?

```
$ nix-build -A qbittorrent
error: attribute ‘base’ missing, at /home/bfo/nixpkgs/pkgs/applications/networking/p2p/qbittorrent/default.nix:22:45
(use ‘--show-trace’ to show detailed location information)
```
