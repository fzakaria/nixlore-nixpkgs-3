From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Profiles do not work as documented
Date: Sat, 16 Jul 2016 19:21:42 +0000
Message-ID: <17018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17018
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took this command from the manual:

`nix-env -p /nix/var/nix/profiles/other-profile -i subversion`

It results in
`error: opening lock file ‘/nix/var/nix/profiles/other-profile.lock’: Permission denied`

See chapter 9 of the Nix manual for the expected behaviour. 

If, however, this is a user-error (can't imagine how), then I would like the error message to say what permissions were expected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17018
