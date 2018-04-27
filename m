From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport request: cups-browsed is broken in NixOS 18.03
Date: Fri, 27 Apr 2018 18:24:50 +0000
Message-ID: <39621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39621
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`cups-filters` 1.20, which is shipped with NixOS 18.03, has broken browsing functionality. This was [fixed](https://github.com/OpenPrinting/cups-filters/releases/tag/release-1-20-2) in 1.20.2. It would be nice if a version bump were backported.

### Steps to reproduce

Notice how remote CUPS queues discovered via Zeroconf aren't added to the local `cupsd` server.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39621
