From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Statically link executables for haskell packages by default
Date: Tue, 05 Sep 2017 10:29:18 +0000
Message-ID: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the merge of multiple outputs PRs (https://github.com/NixOS/nixpkgs/pull/27196 and https://github.com/NixOS/nixpkgs/pull/27209) we have a separate `bin` output.

Meanwhile we have more and more packages in `all-packages.nix` that build with `justStaticExecutables`.

Since we also have dead code elimination for darwin and linux, could we now default to static executables so that runtime closure is really minimal?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29011
