From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Tue, 12 Apr 2016 09:40:48 +0000
Message-ID: <10026.c208818276@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-208818276
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Trying to use `hydra.cryp.to` as  binary cache gives:

```
Caught exception in Hydra::View::NARInfo->process "cannot open file ‘/etc/nix/hydra.cryp.to-1/secret’: Permission denied at /nix/store/5rrmjacsls56gjlgm0ydx85kbksnxfva-hydra-perl-deps/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi/Nix/Utils.pm line 37."
```
