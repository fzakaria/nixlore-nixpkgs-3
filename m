From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault when open a file dialog
Date: Wed, 31 Dec 2014 09:01:35 +0000
Message-ID: <5508.c68430947@nixpkgs.nixlore.dev>
In-Reply-To: <5508@nixpkgs.nixlore.dev>
References: <5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5508#issuecomment-68430947
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you get with:

``` shell
eval find ${QT_PLUGIN_PATH//:/ } 2> /dev/null
```
