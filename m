From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Config generator templates - user, server, etc profiles
Date: Sat, 16 Feb 2019 23:20:30 +0000
Message-ID: <55919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55919
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Usability enhancement

When setting up NixOS, the config generator should have templates for different use cases, like end-user, server, etc. These would store appropriate defaults, such as `allowUnfree = true` for normal humans, while letting the superstitious/inflexible developers who can't stand that feature to initialize their systems with `allowUnfree = false`. 

This problem and solution are a subset of a larger problem and solution: #55924

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55919
