From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insanity: polkit depends on spidermonkey
Date: Sat, 25 Jul 2015 20:20:56 +0000
Message-ID: <8989.c124884357@nixpkgs.nixlore.dev>
In-Reply-To: <8989@nixpkgs.nixlore.dev>
References: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989#issuecomment-124884357
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting thoughtpolice from #nixos:
```
<thoughtpolice> You can disable polkit in your configuration.nix. It's
                unclear how much stuff will continue to work without it,
                I dunno.
<thoughtpolice> e.g. networkmanager enables polkit authorization
                rules. These require JavaScript. Although, it would be
                nice to replace the spidermonkey dependency anyway...
<thoughtpolice> Or rather, the way it will work.
```
