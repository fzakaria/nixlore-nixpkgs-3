From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgres: call initdb on macOS
Date: Sun, 18 Dec 2016 05:31:43 +0000
Message-ID: <21253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21253
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On macOS initdb is not called when postgres is installed. You have to do this manually. It'd be nice if nix could do this for you. I suspect this is related to #21252 as it would make more sense to call initdb if we could install a service definition.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21253
