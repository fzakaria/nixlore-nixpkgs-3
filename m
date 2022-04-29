From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Fri, 29 Apr 2022 18:43:26 +0000
Message-ID: <44307.c1113612315@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-1113612315
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheJeterLP  & @jdouitsis : This ticket is about the nixos service based on the nix built daemon which according to the log you provided (`/opt/teamviewer/tv_bin/teamviewerd -d`) you clearly aren't using. What you report should be filed to your distro's bug tracker.
