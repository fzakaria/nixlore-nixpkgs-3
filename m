From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] my-env: Support for running command directly by load-env-xxx script
Date: Sat, 12 Jul 2014 13:40:04 +0000
Message-ID: <3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3254
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First I don't think there is a reason to run shell as a child of `load-env-xxx` script and not to just `exec` into it.

Also it's often useful to just run a command inside the environment `load-env-xxx command --args`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3254
base-commit: a9858101bc535e3bd08c17e5d052c7083217d5ca
