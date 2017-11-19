From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing for multiple users
Date: Sun, 19 Nov 2017 14:36:40 +0000
Message-ID: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.services.syncthing` allows configuring only one syncthing service. However, multiple users should be configured as separate processes according to syncthing documentation: https://docs.syncthing.net/users/faq.html#how-do-i-configure-multiple-users-on-a-single-machine

It would be nice if `config.services.syncthing` would be converted to a list of syncthing definitions, or whatever is the best way to support multiple syncthing instances.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31826
