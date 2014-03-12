From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages: shellHook, globally override prefix, so development of other packages is possible
Date: Wed, 12 Mar 2014 20:56:06 +0000
Message-ID: <1934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1934
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is usefull, because you can do `python setup.py develop` in other packages and it will just work :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1934
base-commit: 059e8e179bb03e7a315ddd6400c59d36163eaca7
