From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Tue, 02 Oct 2018 19:25:26 +0000
Message-ID: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Lots of updates to Darwin stuff are now possible following @copumpkin's update in #46704.

A few things I want to get to:

- Bump libSystem/XNU to 10.12
- Bump frameworks to 10.12 (or maybe 10.13 for consistency)
- ~Update Security/SecurityTool~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47678
base-commit: 7a3cf0fbca367538dc580aee0d5a26c7ee67097d
