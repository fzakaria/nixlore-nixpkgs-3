From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Package Request] Gradle (auto) completion
Date: Sat, 30 Jun 2018 01:24:53 +0000
Message-ID: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if we are able to have [`gradle-completion`](https://github.com/gradle/gradle-completion), in the same way we have `bash-completion`, and the other _completion siblings_.

I know it's easy to just `cURL` and store `gradle-completion.bash` in `$HOME/.nix-profile/etc/bash_completion.d/`, but doing that we have to allow the user in question to write to that location (I don't really know the repercussions of that...if any) and really defeats the purpose, somehow, of Nix Packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42799
