From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary-cache-less folk suffers from source repository availability/structure variance
Date: Mon, 02 Feb 2015 16:01:54 +0000
Message-ID: <6102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6102
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repositories don't have perfect availability, and even if so, directory layouts change -- ergo, during large rebuild-switch-es it is more of a rule that some source URLs mentioned in the Nix package descriptions become unavailable.

The situation somewhat fits within the tolerance margins on master.. but when one is unable to build a release branch.. it makes one sad indeed.

A global source repository caching layer, that would be tracking central branches would serve a lot of good to those poor souls who insist on compiling from source..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6102
