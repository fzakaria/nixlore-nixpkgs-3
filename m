From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation for how to add to rubyLibs using overriding
Date: Tue, 22 Jul 2014 03:15:49 +0000
Message-ID: <3339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3339
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to maintain a list of ruby gems of specific versions for some of my projects, but I don't want to modify my nixpkgs. Unfortunately I can't figure out how to modify the packages in rubyLibs. I can override individual packages but, unlike (say) haskellPackages, I can't modify the set itself to add new members. `haskellPackages.override` takes an `extension` argument, but `rubyLibs.override` doesn't do the same, and I'm not clever enough to figure out why; it seems that I can only override the arguments that rubyLibs was called with (stdenv, fetchurl, and so on).

Help!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3339
