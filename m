From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx module doesn't log to journal
Date: Mon, 23 Oct 2017 17:27:19 +0000
Message-ID: <30732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30732
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that if you use the default config with `services.nginx.enable = true`, it creates a log folder that doesn't get picked up by `journald`. Is that intentional? It seems unintuitive when everything else goes to the journal by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30732
