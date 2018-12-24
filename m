From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FR: Nextcloud: add more configurable options
Date: Mon, 24 Dec 2018 10:43:04 +0000
Message-ID: <52764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52764
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nextcloud service config is too restrictive and doesn't allow migrating from existing manually set-up nextcloud instance.

- Nextcloud service doesn't allow usage with different servers, such as Caddy.
- User and Group used for nextcloud data are hardcoded, so a user can't integrate existing server setup.
- Data directory path is hardcoded and fixed inside nextcloud home directory.

Ping @Ma27 @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52764
