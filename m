From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channel hasn't updated for 14+ days
Date: Sun, 22 Nov 2015 17:58:15 +0000
Message-ID: <11097.c158781494@nixpkgs.nixlore.dev>
In-Reply-To: <11097@nixpkgs.nixlore.dev>
References: <11097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11097#issuecomment-158781494
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome3.gnome-maps` has been removed by @lethalman , but main hydra machine still fails to run tests because of:
```
mv: error writing '/nix/store/sdsnyczpgyrf801z33g043igch461gk3-xsession': No space left on device
<3>note: build failure may have been caused by lack of free disk space
<3>builder for ‘/nix/store/n24r2qi5h74c1j8h2cilx23zaz1phbpp-xsession.drv’ failed with exit code 1
```
cc @rbvermaa @edolstra
