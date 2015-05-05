From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update http-parser
Date: Tue, 05 May 2015 18:59:27 +0000
Message-ID: <7709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7709
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The io.js 2.0.0 package requires http-parser to either be the version they give us or version 2.5.0. For now, I'm just using the version they give us (so I removed --shared-http-parser), but the package should be updated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7709
