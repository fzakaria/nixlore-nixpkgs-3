From: "shanemikel" <shanemikel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Fri, 03 Mar 2017 00:33:16 +0000
Message-ID: <23414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**DUPLICATE** of #22156 (I screwed up the PR with a force push on my fork)

###### Motivation for this change

I found a script like this in matthiasbeyer/nixos-scripts, but it didn't seem to work.  I think it's a useful thing to have, and would like to see it eventually usable via the Nix CLI.  I saw this feature in Guix, and was impressed.  I think it should work for most, but it has a dependency on a coreutils command which isn't present on OSX out of the box (but is present in the nixpkgs coreutils package).

Not sure how people will feel about the style.  Like any code, I try to abstract my Bash, which tends to be hackish and clunky.  Anyway, I think I found a nice way to do something like an import/include...  If y'all don't like it, I can just copy/paste the lib_bash/temp code directly into the script.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23414
base-commit: 4385a67ef269215b6804689e849ed2bf793363f0
