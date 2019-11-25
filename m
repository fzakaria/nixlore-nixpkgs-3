From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8: 19.1.1 -> 19.2.1
Date: Mon, 25 Nov 2019 20:42:08 +0000
Message-ID: <72331.c558331300@nixpkgs.nixlore.dev>
In-Reply-To: <72331@nixpkgs.nixlore.dev>
References: <72331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72331#issuecomment-558331300
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did screw up the linux build after working with Darwin, but I've fixed all the build errors for linux, but @GrahamcOfBorg doesn't go all the way trough.

```
building of '/nix/store/j5658lwxd2yjc9ip52vp9b9nqyip5ghg-graal-19.2.1.drv' timed out after 3600 seconds
error: build of '/nix/store/j5658lwxd2yjc9ip52vp9b9nqyip5ghg-graal-19.2.1.drv' failed
```

I thought we were mostly dealing with memory problems :)

Otherwise, if anyone has the ability to start a Darwin build on @GrahamcOfBorg, now would be a good time.
