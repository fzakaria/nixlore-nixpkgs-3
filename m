From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea.* should use bundled JRE and not system JRE
Date: Thu, 23 Feb 2017 17:35:28 +0000
Message-ID: <23115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23115
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

IntelliJ IDEA and derived IDEs bundle a JetBrains' modified JRE which improve user experience and contains fixes not yet available in official JRE (especially for font rendering).

It's recommended by JetBrains to use it instead of the system JRE. If the user wants to use the system one, he can still choose to use it from the IDE.

Currently, system JRE is set to be used by the IDE.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23115
