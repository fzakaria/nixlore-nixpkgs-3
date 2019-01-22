From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cachix is broken
Date: Tue, 22 Jan 2019 12:55:26 +0000
Message-ID: <52985.c456389431@nixpkgs.nixlore.dev>
In-Reply-To: <52985@nixpkgs.nixlore.dev>
References: <52985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52985#issuecomment-456389431
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For status follow https://github.com/cachix/cachix/pull/163 - blocked by upstream. Best way to install cachix is still via known good set:

```
$ nix-env -iA cachix -f https://cachix.org/api/v1/install
```
