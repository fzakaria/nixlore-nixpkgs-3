From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to disable binary cache
Date: Sat, 08 Apr 2017 08:12:52 +0000
Message-ID: <20542.c292702999@nixpkgs.nixlore.dev>
In-Reply-To: <20542@nixpkgs.nixlore.dev>
References: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542#issuecomment-292702999
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @joachifm  mentioned:
from `man nix.conf`
```
       build-use-substitutes
           If set to true (default), Nix will use binary substitutes if available. This option can
           be disabled to force building from source.
```
probably that's the way.
@spacekitteh let us know if that's working for you.
