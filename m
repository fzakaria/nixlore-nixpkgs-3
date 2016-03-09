From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tar references gzip out of the path.
Date: Wed, 09 Mar 2016 04:37:43 +0000
Message-ID: <13783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13783
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If gzip isn't in your path `tar -czf ...` fails with "gzip: Cannot exec: No such file or directory"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13783
