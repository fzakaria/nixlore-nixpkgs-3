From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Tue, 30 Jun 2015 00:50:50 +0000
Message-ID: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash of the `cargo` git repository returned by `fetchgit` has changed twice already, even though the git revision didn't change (see de322b48b7006cf72d6adc37a833f2e045950536 and now #8566).

See also: #4752 and #4767

cc @bjornfor and @madjar (due to #4767).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8567
