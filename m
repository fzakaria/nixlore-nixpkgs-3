From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Port hoogleLocal to haskell-ng
Date: Fri, 17 Apr 2015 20:09:21 +0000
Message-ID: <7432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7432
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ditto. This should probably be done before dropping old Haskell infrastructure completely. Also affects e.g. `lambdabot` and other packages which use Hoogle.
cc @peti . Probably I'll look at it myself at some point, but unfortunately I don't know much about Hoogle and I couldn't understand what current wrapper does from quick reading.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7432
