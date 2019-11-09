From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to override libxml2 and libxslt with pythonSupport = false
Date: Sat, 09 Nov 2019 14:39:39 +0000
Message-ID: <73102.c552106333@nixpkgs.nixlore.dev>
In-Reply-To: <73102@nixpkgs.nixlore.dev>
References: <73102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73102#issuecomment-552106333
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason
```nix
libxslt = super.libxslt.override { pythonSupport = false; };
```
does not seem to function. Pass in a string e.g., and see what happens. I am puzzled by this.
