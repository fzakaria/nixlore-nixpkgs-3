From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Okular's PDF rendering is awful
Date: Mon, 16 Feb 2015 15:50:36 +0000
Message-ID: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okular's PDF rendering is singularly awful. Font shapes are distorted and there is no graphics anti-aliasing. The lack of graphics anti-aliasing is a real deal-breaker: it's common for scientific journals to scan old articles at fairly low resolution and rely on client-side anti-aliasing to make text legible.
Evince, which also uses Poppler to render PDFs, has correct rendering. Okular does not have this problem on other Linux distributions, e.g. Gentoo. This affects KDE 4 and KDE 5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6366
