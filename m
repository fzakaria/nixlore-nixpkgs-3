From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable syncthing's update notification
Date: Mon, 20 Jul 2015 19:56:03 +0000
Message-ID: <8910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8910
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit annoying to see the web interface get spammed with error messages (due to not being able to update) every time a `syncthing` update is available.

After a bit of searching there seems to be a way to disable [updates](https://github.com/syncthing/syncthing/blob/master/build.sh#L61). However, I'm not at all familiar with `go`, and doubly not in the context of `nix`.

Would it be possible to build `syncthing` with updates disabled?

Thanks!

/cc @matejc @ctheune

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8910
