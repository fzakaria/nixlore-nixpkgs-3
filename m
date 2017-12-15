From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphviz download source is gone
Date: Fri, 15 Dec 2017 12:09:08 +0000
Message-ID: <32708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32708
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
trying http://www.graphviz.org/pub/graphviz/ARCHIVE/graphviz-2.40.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download graphviz-2.40.1.tar.gz from any mirror

```

### Steps to reproduce
Build graphviz on current master (1a98fc40e9bbfe6bdf17930b5fa926b3f50e5d27)

@bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32708
