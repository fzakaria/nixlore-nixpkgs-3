From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php56: 5.6.15 -> 5.6.16
Date: Sat, 28 Nov 2015 16:55:20 +0000
Message-ID: <11326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11326
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @cillianderoiste

tested locally:
```
echo '<?php echo "foo";' | ./result/bin/php
foo
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11326
base-commit: 6955e7cd09eda5276dc5c23dc817ae5a4cb4444e
