From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gummiboot-builder: Delete garbage files before copying new ones
Date: Fri, 10 Jan 2014 15:22:02 +0000
Message-ID: <1483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1483
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In low disk space situations, there might not be enough room on `/boot` for the new kernels and initrds before removing the garbage ones, but there would be if instead old kernels were removed first.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1483
