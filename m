From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: build user service file
Date: Sat, 14 Nov 2015 16:34:16 +0000
Message-ID: <10018.c156718067@nixpkgs.nixlore.dev>
In-Reply-To: <10018@nixpkgs.nixlore.dev>
References: <10018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10018#issuecomment-156718067
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Not that I’m aware of:

``` nix
{ systemd.user.services.redshift = redshift; }
```

Only provides a user service file, which has to be enabled manually, and the system service file is still inside a mkIf.

Are you on NixCon?
