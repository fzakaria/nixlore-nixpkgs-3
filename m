From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.11 -> 0.9.15.post1
Date: Tue, 23 Jan 2018 14:28:31 +0000
Message-ID: <33992.r90840538@nixpkgs.nixlore.dev>
In-Reply-To: <33992@nixpkgs.nixlore.dev>
References: <33992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33992#pullrequestreview-90840538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
buildbot.test.unit.test_version.VersioningUtilsTests_PKG.test_gitDescribeToPep440devVersion
buildbot.test.unit.test_version.VersioningUtilsTests_PKG.test_gitDescribeToPep440p1dev
buildbot.test.unit.test_version.VersioningUtilsTests_PKG.test_gitDescribeToPep440p1tag
buildbot.test.unit.test_version.VersioningUtilsTests_PKG.test_gitDescribeToPep440tag
-------------------------------------------------------------------------------
Ran 5231 tests in 379.563s

FAILED (skips=236, errors=15, successes=4986)
builder for '/nix/store/na67ynjz6fc4b5wprl6xpyfgpmlsjq8k-buildbot-0.9.15.post1.drv' failed with exit code 1
error: build of '/nix/store/na67ynjz6fc4b5wprl6xpyfgpmlsjq8k-buildbot-0.9.15.post1.drv' failed
```
