From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store-1.7.3 fails to build on darwin
Date: Fri, 05 Apr 2019 01:04:43 +0000
Message-ID: <58975.c480115010@nixpkgs.nixlore.dev>
In-Reply-To: <58975@nixpkgs.nixlore.dev>
References: <58975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58975#issuecomment-480115010
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm running into this as well. interestingly, building using nix-shell works.
```sh
nix-shell '<nixpkgs>' -A pass
genericBuild
# passes all tests
```
