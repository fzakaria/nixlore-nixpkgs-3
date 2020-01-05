From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity build is broken
Date: Sun, 05 Jan 2020 11:42:52 +0000
Message-ID: <76978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76978
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
$ nix-instantiate -A duplicity
error: cachetools-4.0.0 not supported for interpreter python2.7
~~~

This regression was caused by 62094862af271fd5299ad9c03c4d0cd3aa63be66 from @jonringer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76978
