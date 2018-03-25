From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: install docs to $out/share/doc
Date: Sun, 25 Mar 2018 14:28:47 +0000
Message-ID: <37767.c375974620@nixpkgs.nixlore.dev>
In-Reply-To: <37767@nixpkgs.nixlore.dev>
References: <37767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37767#issuecomment-375974620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37767&attempt_id=f3fa1959-216b-49e1-9f49-ec1ad65df6cf)

Attempted: fail2ban

Partial log (click to expand)
```
shrinking /nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/bin/fail2ban-python
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/lib  /nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/bin
patching script interpreter paths in /nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2
checking for references to /build in /nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2...
wrapping `/nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/bin/fail2ban-client'...
wrapping `/nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/bin/fail2ban-regex'...
wrapping `/nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/bin/fail2ban-server'...
wrapping `/nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2/bin/fail2ban-testcases'...
/nix/store/29qm4zz05bg956xnkq5mvsb6wxq2245z-fail2ban-0.10.2
```
