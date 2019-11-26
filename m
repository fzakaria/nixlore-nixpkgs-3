From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsettings-desktop-schemas dep missing for Next browser
Date: Tue, 26 Nov 2019 11:16:45 +0000
Message-ID: <74258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74258
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/atlas-engineer/next/issues/496 says that Next only renders a blank page on Nix.  In my experience, this is because the propagated input `gsettings-desktop-schemas` is missing.

### Steps to reproduce

Install Next in a profile that does not have `gsettings-desktop-schemas`.  Start Next.

## Technical details

Reporting this on behalf of a Nix user, I don't have Nix myself, sorry.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74258
