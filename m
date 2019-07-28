From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Sun, 28 Jul 2019 22:32:46 +0000
Message-ID: <60386.c515800866@nixpkgs.nixlore.dev>
In-Reply-To: <60386@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#issuecomment-515800866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So sorry to have let this sit for so long @rvolosatovs.

How about just emulate the output structure from `buildGoPackage` and have
```
outputs = [ "bin" "out" ];
```

and call it a day?

Or the other alternative mentioned that would break configs.
