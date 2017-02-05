From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode packages are no longer downloadable
Date: Sun, 05 Feb 2017 14:37:42 +0000
Message-ID: <22465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22465
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-build -A vscode` fails with:
```
these derivations will be built:
  /nix/store/qcf20qap9lfqm8s5iwmrq6i5i227zv44-code-stable-code_1.9.0-1486023356_amd64.tar.gz.drv
  /nix/store/389nvvpblfzh0c05mdp540xmig4wfq5k-vscode-1.9.0.drv
building path(s) ‘/nix/store/6sj3yp6vv9jwch4jycjjms3lzaaqhdn3-code-stable-code_1.9.0-1486023356_amd64.tar.gz’

trying https://az764295.vo.msecnd.net/stable/38746938a4ab94f2f57d9e1309c51fd6fb37553d/code-stable-code_1.9.0-1486023356_amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
```

@xwvvvvwx @jansuchomel How did you get the download links for vscode?  I wanted to update it and looked on the vscode website for the links, but couldn't find the ones with the timestamps.

## Technical details

* System: `17.03pre100133.a14217e (Gorilla)`
* Nix version: 1.11.6
* Nixpkgs version: c226a93a9effa2ee1d5eb0fb1aa22befa78192fc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22465
