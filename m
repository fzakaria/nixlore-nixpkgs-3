From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump tint2 to 0.12
Date: Mon, 15 Feb 2016 22:56:33 +0000
Message-ID: <13018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13018
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first pull request to nixpkgs, so be gentle!

The version of tint2 currently in nixpkgs was 0.11, but 0.12 has been out for a while now. Also, tint2 has moved from Google Code to GitLab, so I changed the home page URL.

I used substituteInPlace to modify the references to /usr/share, because AFAICT, NixOS uses a different set of directories. Not sure if hard coding the NixOS choices is the right thing to do here, but it works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13018
base-commit: fc85f1beedffe55925484747944873fab59f9a06
