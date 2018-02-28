From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.2.4 -> 4.3.4
Date: Wed, 28 Feb 2018 02:15:14 +0000
Message-ID: <35913.c369097337@nixpkgs.nixlore.dev>
In-Reply-To: <35913@nixpkgs.nixlore.dev>
References: <35913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35913#issuecomment-369097337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35913&attempt_id=442f8312-c9b2-4126-aa11-407327df151c)

Partial log (click to expand)
```
shrinking /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/sbin/statusmap.cgi
shrinking /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/sbin/avail.cgi
shrinking /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/sbin/history.cgi
shrinking /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/bin/nagiostats
shrinking /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/bin/nagios
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/bin  /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/sbin 
patching script interpreter paths in /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4
checking for references to /tmp/nix-build-nagios-4.3.4.drv-0 in /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4...
moving /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/sbin/* to /nix/store/h6fdhwd698dwp4v91x1hqsjymrhr230b-nagios-4.3.4/bin
```
