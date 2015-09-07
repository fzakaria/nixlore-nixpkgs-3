From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update emacs solarized theme and fix the name
Date: Mon, 07 Sep 2015 13:24:45 +0000
Message-ID: <9694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9694
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this is the best way forward, as it changes the name of the package, but I believe the former name is a mistake.

Also, this version of the solarized theme changes the api slightly, instead of having two themes, one dark and one light, it has just one and the background is controlled with a customisable variable.

Bottom line, this will break people's .emacs since they cannot do `(load-theme solarized-dark)` any more

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9694
base-commit: 24c0ca1f5d95bb5159316adcc38fed1da397579a
