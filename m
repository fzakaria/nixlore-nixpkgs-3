From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma desktop wrappers
Date: Thu, 28 Jul 2016 16:27:49 +0000
Message-ID: <17345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17345
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping individual Plasma desktop packages is not satisfactory. Instead, we need one set of wrappers, through `startkde`, applied to the entire desktop. It turns out this is actually necessary, and not just a trick to improve closure size.

Work is in-progress on [ttuegel/nixpkgs:plasma-closure-size](https://github.com/ttuegel/nixpkgs/tree/plasma-closure-size).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17345
