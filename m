From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] offlineimap: enable support for the sqlite status backend
Date: Mon, 22 Apr 2013 09:56:28 +0000
Message-ID: <477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... for it speeds things up considerably. if preferred i would also be able to add it as an option.

enabling doesn't change the behaviour of offlineimap at once. instead it has to be activated in the configuration file .offlineimaprc by an entry of "status_backend = sqlite" in the account section.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477
base-commit: b6c87f9f29aa1d6445ee6bce995757bc95ba85a9
