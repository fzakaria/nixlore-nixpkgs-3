From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dmd: Avoid depending on gcc for the darwin build
Date: Fri, 25 Dec 2015 20:31:28 +0000
Message-ID: <11949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11949
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was not able to build dmd on darwin due to issues with the gcc build. Most probably due to ef17efa99b0e644bbd2a28c0c3cfe5a2e57b21ea

@ThomasMader would be nice if you could cross check, hope I did not screw anything from your change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11949
base-commit: 5a2f0541a1ff3756bae30b0115c1610222858a8f
