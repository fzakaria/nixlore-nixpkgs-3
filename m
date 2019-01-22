From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: resilio sync listen to 0.0.0.0 by default
Date: Tue, 22 Jan 2019 20:58:25 +0000
Message-ID: <54482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54482
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

By default resilio listen to 0.0.0.0. I wanted to know if it would not be more reasonable to listen on 127.0.0.1

https://github.com/NixOS/nixpkgs/blob/b43c4d8b758a3965067b24f3796cdd532756a2ce/nixos/modules/services/networking/resilio.nix#L112 

It is only an admin interface that has no influence on the other components of the application.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54482
