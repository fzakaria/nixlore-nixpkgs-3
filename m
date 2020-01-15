From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Replace short URL from #63103 with full URL.
Date: Wed, 15 Jan 2020 14:04:34 +0000
Message-ID: <77768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77768
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's polite to show a user where a URL is taking them before they follow it. Also, the message is already (helpfully) verbose, so there's not much benefit in using a shortener in the first place.

This change also makes the documentation consistent with existing practice when referring to GitHub pull requests in user-visible strings; see, for example:

https://github.com/NixOS/nixpkgs/blob/cd6ac55fb1b4dc75418550cdd75edc8522bf1e9b/pkgs/top-level/all-packages.nix#L25036

https://github.com/NixOS/nixpkgs/blob/273ec2332283bab059e1c665a65effe48ed59aa1/pkgs/development/libraries/jasper/default.nix#L47

https://github.com/NixOS/nixpkgs/blob/0107ee8c322e57cdb2ebcc1c9c4286ff7db53d5c/pkgs/applications/networking/mailreaders/mailpile/default.nix#L49

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77768
base-commit: cd6ac55fb1b4dc75418550cdd75edc8522bf1e9b
