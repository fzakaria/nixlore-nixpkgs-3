From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rssh: Make rssh a valid shell
Date: Thu, 01 Dec 2016 13:51:07 +0000
Message-ID: <20834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20834
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rssh package did not have the 'shellPath' attribute, so it could not
be used as the default shell for a nixos user. I fixed this by adding
the attribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20834
base-commit: 130bc32268286748a40c57e65d3d172daf944b4e
