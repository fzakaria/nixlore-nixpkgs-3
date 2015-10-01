From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WINE configuration?
Date: Thu, 01 Oct 2015 10:45:18 +0000
Message-ID: <10165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10165
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether to file this on Nix or nixpkgs... Since _somebody_ around here is maintaining a WINE package, I figure I might as well ask it here :)

Anyhow, my usecase is wanting to build a Nix package for a Windows application, against a specific version and configuration of WINE, as well as a specific set of runtimes (think PlayOnLinux-style or winetricks, but preferably without either of those). How would one typically approach this with Nix?

I have no issues with reimplementing functionality for this if needed, I'm just not really sure what the packages would look like; the "bigger picture", so to say. My knowledge of Nix is still limited (especially where it concerns "plugin"-like things, like Windows runtimes under WINE), so I could use some direction here.

I should note that I don't necessarily need this to be merged into nixpkgs; hence my uncertainty where to file this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10165
