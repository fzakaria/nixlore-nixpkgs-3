From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ckb-next : The "*" script could not be loaded. please check your animation directory
Date: Sat, 24 Aug 2019 00:29:48 +0000
Message-ID: <67371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67371
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Animation don't work anymore, and i get this error message
![image](https://user-images.githubusercontent.com/11599075/63630008-cfd60280-c616-11e9-86e5-c088120d0854.png)

Also it needs to be patched so it works with Qt stdenv.mkDerivation -> mkDerivation
and add wrapQtAppsHook

Lastly it would be nice for the package to be updated to 0.4.0 from 0.3.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67371
