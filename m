From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enchive: init at 3.3
Date: Tue, 29 Aug 2017 19:44:11 +0000
Message-ID: <28713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28713
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Enchive is a tool to encrypt files to yourself for long-term archival. It's a focused, simple alternative to more complex solutions such as GnuPG or encrypted filesystems. Enchive has no external dependencies and is trivial to build for local use. Portability is emphasized over performance.
[github repo](
https://github.com/skeeto/enchive)

The readme says it's compatible with:
> Linux, BSD, macOS, Windows

But I tested it only under NixOS, platforms might need to be adjusted

Also, I do not know how to pre-compile the emacs mode that comes with it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28713
base-commit: f2d1abf3661de0a98ed6fa767ac47bf4d54093b7
