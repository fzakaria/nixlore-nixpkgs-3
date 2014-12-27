From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Does it make sense for propagatedBuildInputs to get written out in fixupPhase?
Date: Sat, 27 Dec 2014 18:01:57 +0000
Message-ID: <5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5483
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs documentation says it does typical fixuppy things, like stripping executables. I was very confused when my `propagatedBuildInputs` specification turned out to be a no-op when I disabled `fixupPhase` in my expression. I eventually figured it out, but it seems counterintuitive and like a questionable place for that behavior to happen. Is there somewhere better for it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5483
