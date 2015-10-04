From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: add "extraBindMounts" option?
Date: Sun, 04 Oct 2015 11:38:37 +0000
Message-ID: <10204.c145337940@nixpkgs.nixlore.dev>
In-Reply-To: <10204@nixpkgs.nixlore.dev>
References: <10204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10204#issuecomment-145337940
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: I saw the dict, but I don't know Ruby :-)
If you can have a look, that'd be great.

Mhm, having the Ruby-part take an envvar, which can be initialized/prepended from nix build-fhs-userenv flags (in addition to being set at runtime) sounds nice. Best of both worlds.
