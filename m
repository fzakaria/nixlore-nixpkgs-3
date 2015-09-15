From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Instructions on how to set a user shell correctly
Date: Tue, 15 Sep 2015 11:05:49 +0000
Message-ID: <9872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9872
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A the moment the instructions on how to set a user shell correctly are rather hand-wavey and easy to misconfigure. For example I was told that `bash` is the wrong choice (https://github.com/NixOS/nix/issues/644#issuecomment-140075874) which is mentioned nowhere.

This is further complicated because `users.defaultUserShell` has no default.

The way of setting it to `current-system/sw` does look like more of a hack to me.

What I’d like have is a nix symbol for the most used shells and an easy way to turn a shell into one.
Maybe a shell type would make sense?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9872
