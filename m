From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Fri, 16 Sep 2016 07:19:31 +0000
Message-ID: <18209.c247534697@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-247534697
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're down to 18 failures:
- `pump.io` will get removed unless someone updates it https://github.com/NixOS/nixpkgs/pull/18615
- `mysqlWorkbench` is being worked on by Karn
- `x42-plugins` fail to unpack?
- we should probably just disable the remaining kernel modules failures
- grsecurity, mathics and virtualbox tests need fixing
- it looks like @offlinehacker is busy, anyone else wants to upgrade `amdappsdkFull`?
