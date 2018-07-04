From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.0 -> 4.4.1
Date: Wed, 04 Jul 2018 04:52:39 +0000
Message-ID: <42980.c402362532@nixpkgs.nixlore.dev>
In-Reply-To: <42980@nixpkgs.nixlore.dev>
References: <42980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42980#issuecomment-402362532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42980&attempt_id=f78b6b40-bd62-4730-ac35-d97cbb7f4935)

Attempted: nagios

Partial log (click to expand)
```
shrinking /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin/statuswml.cgi
shrinking /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin/statuswrl.cgi
shrinking /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin/summary.cgi
shrinking /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin/tac.cgi
shrinking /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin/trends.cgi
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/bin  /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin
patching script interpreter paths in /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1
checking for references to /build in /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1...
moving /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/sbin/* to /nix/store/pgbqarrqn64rgx44qk9ijmw4z7lpira4-nagios-4.4.1/bin
```
