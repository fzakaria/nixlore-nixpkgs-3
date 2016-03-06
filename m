From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spark Hash Failing
Date: Sun, 06 Mar 2016 04:26:11 +0000
Message-ID: <13703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13703
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The spark hash on master doesn't match the binary at the URL.

```
building path(s) ‘/nix/store/w7a552hvyai19q35i31xlfijsl14l6i5-spark-1.6.0-bin-cdh4.tgz’

trying http://www.eu.apache.org/dist/spark/spark-1.6.0/spark-1.6.0-bin-cdh4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  240M  100  240M    0     0  1172k      0  0:03:30  0:03:30 --:--:--  917k
unpacking source archive /tmp/nix-build-spark-1.6.0-bin-cdh4.tgz.drv-0/spark-1.6.0-bin-cdh4.tgz
output path ‘/nix/store/w7a552hvyai19q35i31xlfijsl14l6i5-spark-1.6.0-bin-cdh4.tgz’ has r:sha256 hash ‘19ycx1r8g82vkvzmn9wxkssmv2damrg72yfmrgzpc6xyh071g91c’ when ‘0waq8xx4bjj1yvfbadv1gdvz8s4kh5zasicv2n5623ld6lj7zgad’ was expected
cannot build derivation ‘/nix/store/7hq1lnbav3wk85sb217nxk27dzpiq8an-spark-1.6.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7hq1lnbav3wk85sb217nxk27dzpiq8an-spark-1.6.0.drv’ failed
```

cc: @mboes @samuelrivas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13703
