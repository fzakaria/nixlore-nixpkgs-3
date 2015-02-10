From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing `nixos-rebuild switch` because of long networking.extraHosts
Date: Tue, 10 Feb 2015 00:43:05 +0000
Message-ID: <6276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6276
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `networking.extraHosts` has about 900,000 entries, which caused the `nixos-rebuild switch` command to fail because somewhere the bash gets too many arguments.

I guess you guys should know that...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6276
