From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services definitions on OS X
Date: Sun, 18 Dec 2016 05:29:35 +0000
Message-ID: <21252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21252
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no launchd services for servers such as postgres on macOS, you have to manually start/stop postgres yourself. While it is trivial to create a script/alias to do this or even write the service definition yourself, it would be nice if nix could do it for you.

#5246 was opened to address this but it was abandoned.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21252
