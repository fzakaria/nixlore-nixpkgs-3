From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CodiMD does not provide options for storing db password outside the Nix store
Date: Sat, 16 Nov 2019 13:58:02 +0000
Message-ID: <73502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73502
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to use the [CodiMD](https://nixos.org/nixos/options.html#services.codimd) service but AFAIU there is no way to store the database password outside the store (see #24288).

Is it please possible to add an option - e.g. `services.codimd.configuration.dbURLFile` - that reads del database URL (and password) from a file?

Something like `services.nextcloud.config.adminpassFile`?

Thanks! Gio'

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73502
