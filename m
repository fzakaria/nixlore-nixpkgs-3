From: "mvcisback" <mvcisback@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: bluetooth support is missing
Date: Wed, 18 Feb 2015 01:45:03 +0000
Message-ID: <6414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6414
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> self.conn = socket.socket(socket.AF_BLUETOOTH, socket.SOCK_STREAM,
> AttributeError: 'module' object has no attribute 'AF_BLUETOOTH'

Have not tested with other python versions.

I have `hardware.bluetooth.enable = true` and the modules seem to be loaded

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6414
