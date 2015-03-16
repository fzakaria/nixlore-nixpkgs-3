From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-url fails to fetch local file (1.5G)
Date: Mon, 16 Mar 2015 10:23:31 +0000
Message-ID: <6828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6828
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-prefetch-url file:///home/ielectric/Downloads/PA_Linux_79317.tar.bz2                                                                                                                                                        
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 52 1463M   52  767M    0     0   519M      0  0:00:02  0:00:01  0:00:01  520M
curl: (23) Failed writing body (12256 != 16383)
/run/current-system/sw/bin/nix-prefetch-url: download of ‘file:///home/ielectric/Downloads/PA_Linux_79317.tar.bz2’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6828
