From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver/awesome buggy video output when changing resolution of screen
Date: Sat, 21 Oct 2017 10:12:04 +0000
Message-ID: <30502.c338380789@nixpkgs.nixlore.dev>
In-Reply-To: <30502@nixpkgs.nixlore.dev>
References: <30502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30502#issuecomment-338380789
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did the upgrade to `X.Org X Server 1.19.5`. This screenshot is from a dual head setup. Regarding the driver: back in arch, that happend both on nouveau and nvidia driver. Today this happens on nouveau, but on my laptop too, which has an intel igp (that seems to have good driver support). Maybe an kernel/driver problem which was resolved later on?
![2017-10-21t12 06 01_1824x768](https://user-images.githubusercontent.com/20400405/31850769-b114248c-b658-11e7-8254-808faa476995.png)
