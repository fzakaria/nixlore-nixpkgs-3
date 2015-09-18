From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Add gotty
Date: Fri, 18 Sep 2015 19:55:05 +0000
Message-ID: <9923.c141551199@nixpkgs.nixlore.dev>
In-Reply-To: <9923@nixpkgs.nixlore.dev>
References: <9923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9923#issuecomment-141551199
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it builds for me now, I can start it, but only with the storage path. The last output of the build process is this:

```
patching script interpreter paths in /nix/store/z0180xxhqyw82dlwiy79mzk514j3fdv6-go1.5-gotty-v0.0.10-bin
output ‘/nix/store/apwnn7vvcr4jb28y49sbji9xnlrqg81m-go1.5-gotty-v0.0.10’ is not allowed to refer to path ‘/nix/store/f8wvc00zgjlgrsh6wj7v1nbjp6vr7k25-go-1.5.1’
error: build of ‘/nix/store/sdmg98lqfhdfqsa8gl9d9inxfh92plji-go1.5-gotty-v0.0.10.drv’ failed
```
