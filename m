From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Downgrade wine-mono
Date: Wed, 22 Jan 2020 17:57:35 +0000
Message-ID: <78309.c577308789@nixpkgs.nixlore.dev>
In-Reply-To: <78309@nixpkgs.nixlore.dev>
References: <78309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78309#issuecomment-577308789
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the version is hard coded at these locations:
```
wine/dlls/mscoree/mscoree_private.h:48:#define WINE_MONO_VERSION "4.9.4"
wine/dlls/appwiz.cpl/addons.c:61:#define MONO_VERSION "4.9.4"
```
