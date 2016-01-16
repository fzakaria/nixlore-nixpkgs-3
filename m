From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex: Incorrect permissions on initial setup
Date: Sat, 16 Jan 2016 14:18:43 +0000
Message-ID: <12422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12422
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a computer which did not previously have Plex installed, after setting services.plex.enable = true, a /var/lib/plex/ subdirectory was created with owner root:root. This made Plex fail to start, necessitating a manual chown.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12422
