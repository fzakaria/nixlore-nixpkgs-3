From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin Mojave: request to backport #59278
Date: Fri, 12 Apr 2019 07:44:09 +0000
Message-ID: <59341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59341
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A [recent PR](https://github.com/NixOS/nixpkgs/pull/59278) fixed a regression on macOS Mojave that caused certain package builds to fail. The fix is available on master, but should (IMO) also be applied to previous versions of nixpkgs (e.g. 18.09, 18.03, etc), so users that depend on pinning those versions can continue to do so on Mojave.

For example, I need to use Elm 0.18, and the only way to do this is to pin to `nixos/nixpkgs#18.03`. This doesn't work on Mojave, as I get an error message described by [this ticket](https://github.com/obsidiansystems/obelisk/issues/183).

I would offer a PR myself, but I think the work required is beyond my skill-set. Is someone able to do this? Or, weigh in whether this is a viable solution?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59341
