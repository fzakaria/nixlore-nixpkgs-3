From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero can't open pdf/open links
Date: Sat, 02 Feb 2019 10:43:18 +0000
Message-ID: <48814.c459954975@nixpkgs.nixlore.dev>
In-Reply-To: <48814@nixpkgs.nixlore.dev>
References: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814#issuecomment-459954975
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickHu
> 
> > ... and setting `QT_QPA_PLATFORM_PLUGIN_PATH=/run/current-system/sw/lib/qt-5.12/plugins`
> 
> Could you tell me where exactly you set that?

In  `$HOME/.xprofile`, add something like
```
export QT_QPA_PLATFORM_PLUGIN_PATH=/run/current-system/sw/lib/qt-5.12/plugins
```
