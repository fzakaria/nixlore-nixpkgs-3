From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli refuses to sync
Date: Wed, 28 Feb 2018 19:29:48 +0000
Message-ID: <35303.c369354941@nixpkgs.nixlore.dev>
In-Reply-To: <35303@nixpkgs.nixlore.dev>
References: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303#issuecomment-369354941
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. 
My existing Dropbox folder doesn't sync anymore.

It changes between
```sh
$> dropbox status
Syncing (10,217 files remaining)
Uploading 10,217 files...
```
and
```sh
$> dropbox status
Connecting...
Syncing (10,217 files remaining)
Uploading 10,217 files...
```

Deleting `~/.dropbox*` and `~/Dropbox` doesn't help.
