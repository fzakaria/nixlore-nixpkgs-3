From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.enableAllFirmware results in upstream URL error
Date: Fri, 04 May 2018 21:06:34 +0000
Message-ID: <39969.c386735180@nixpkgs.nixlore.dev>
In-Reply-To: <39969@nixpkgs.nixlore.dev>
References: <39969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39969#issuecomment-386735180
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting it downloaded correctly:

```
$ nix-prefetch-url http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/04/852bb503-de7b-4810-a7dd-cbab62742f09_7cf83a4c194116648d17707ae37d564f9c70bec2.cab
path is '/nix/store/wplsilwf442sr0d5pxjwivi1ydscwkcw-852bb503-de7b-4810-a7dd-cbab62742f09_7cf83a4c194116648d17707ae37d564f9c70bec2.cab'
1b1qjwxjk4y91l3iz157kms8601n0mmiik32cs6w9b1q4sl4pxx9
```
