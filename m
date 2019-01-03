From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.shrink-whitespace.src returns 404
Date: Thu, 03 Jan 2019 07:30:10 +0000
Message-ID: <53280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53280
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building emacsPackages.shrink-whitespace on master, I get this:

```
  trying https://gitlab.com/api/v4/projects/jcpetkovich%2Fshrink-whitespace.el/repository/archive.tar.gz?sha=0407b89c142bd17e65edb666f35e2c6755bd0867
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download source from any mirror
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53280
