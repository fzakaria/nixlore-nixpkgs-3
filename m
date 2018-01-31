From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Wed, 31 Jan 2018 19:46:33 +0000
Message-ID: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using Emacs as a service in NixOS, in a tty ``EDITOR`` is not set; at least here it's nano.
``VISUAL`` is not set at all.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34467
