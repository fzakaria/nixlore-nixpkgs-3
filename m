From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uvloop isn't using system libuv
Date: Tue, 11 Jun 2019 02:04:40 +0000
Message-ID: <62970.c500657451@nixpkgs.nixlore.dev>
In-Reply-To: <62970@nixpkgs.nixlore.dev>
References: <62970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62970#issuecomment-500657451
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't that be an easy fix like?
```
setupPyBuildFlags = [
    "use-system-libuv"
];
```

###### ('cython-always' might be a good idea too)
