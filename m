From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use nix-shell from a user account
Date: Sun, 11 Jan 2015 19:06:22 +0000
Message-ID: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error:

```
Error in tempdir() using /run/user/0/nix-shell.XXXXXX: Could not create directory /run/user/0/nix-shell.xmEBqu: Permission denied at /nix/store/5xk3w1b9np5s5r7y67bc32mrbnpd7gly-nix-1.8/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi/Nix/Utils.pm line 45.
```

`-v` doesn’t give any more information.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5712
