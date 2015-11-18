From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: Source cannot be downloaded
Date: Wed, 18 Nov 2015 00:49:25 +0000
Message-ID: <11107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11107
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source URLs has become unavailable:

```
$ wget 'https://github.com/kovidgoyal/calibre/releases/download/v2.43.0/calibre-2.43.0.tar.xz'
--2015-11-18 08:44:32--  https://github.com/kovidgoyal/calibre/releases/download/v2.43.0/calibre-2.43.0.tar.xz
Resolving github.com (github.com)... 192.30.252.131
Connecting to github.com (github.com)|192.30.252.131|:443... connected.
HTTP request sent, awaiting response... 404 Not Found
2015-11-18 08:44:33 ERROR 404: Not Found.

$ wget 'https://github.com/kovidgoyal/calibre/releases/download/v2.36.0/calibre-2.36.0.tar.xz'
--2015-11-18 08:48:28--  https://github.com/kovidgoyal/calibre/releases/download/v2.36.0/calibre-2.36.0.tar.xz
Resolving github.com (github.com)... 192.30.252.131
Connecting to github.com (github.com)|192.30.252.131|:443... connected.
HTTP request sent, awaiting response... 404 Not Found
2015-11-18 08:48:30 ERROR 404: Not Found.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11107
