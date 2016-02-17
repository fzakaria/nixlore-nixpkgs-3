From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell: #!-scripts failing
Date: Wed, 17 Feb 2016 16:15:25 +0000
Message-ID: <13073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13073
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example script: http://sprunge.us/DDJX

But no matter what I try to run, I get the same error.
```
Use of uninitialized value $line in substitution (s///) at /nix/store/kh16fv1c81f64b3bz5cdqrjxnrkrpx4p-perl-5.20.2/lib/perl5/5.20.2/Text/ParseWords.pm line 20, <SCRIPT> line 2.
error: getting status of ‘/home/svein/bin/1’: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13073
