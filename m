From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-18.03: Update VLC to version 3.0.3
Date: Wed, 18 Jul 2018 04:00:07 +0000
Message-ID: <43642.c405801684@nixpkgs.nixlore.dev>
In-Reply-To: <43642@nixpkgs.nixlore.dev>
References: <43642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43642#issuecomment-405801684
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me running:

```
nix run -f http://github.com/stefano-m/nixpkgs/archive/release-18.03.tar.gz vlc -c vlc
```
