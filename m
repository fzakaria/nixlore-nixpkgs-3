From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodejs-argon: init at 2.4.1, nodejs-4_1: renamed to nodejs-stable
Date: Mon, 16 Nov 2015 06:14:25 +0000
Message-ID: <11043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11043
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to get this to build, but waiting on gcc. ;.;  I think it'll build properly though, since it's just pulling the current nodejs default.nix into its own package.

I also replaced the nodejs-4_1 package with a nodejs-stable package, since tracking each individual minor release seems like it's not worth it, and the nodejs-4_1 package is pointing at 4.2.1 right now (which is the same as argon, but nodejs-stable will be updated to 5.0.0 at some point)

These changes (along with the removal of io.js awhile back) should be documented somewhere.

I'm not sure what to put in the commit message for this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11043
base-commit: 09b7a691f702989acc4398c5bb835b8552a50e51
