From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefecth-url failure, possibly with large files
Date: Thu, 05 Jun 2014 00:35:18 +0000
Message-ID: <2829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2829
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefecth-url` fails when trying to import `xcode_5.1.dmg`. Can you suggest a good way to diagnose what's going on here? I'd be more than happy to supply logs, if only I knew how.

```
$ nix-prefetch-url file://$HOME/Desktop/xcode_5.1.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2181M  100 2181M    0     0  40.9M      0  0:00:53  0:00:53 --:--:-- 38.7M
terminate called after throwing an instance of 'nix::SysError'
[1]    76099 abort      nix-prefetch-url file://$HOME/Desktop/xcode_5.1.dmg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2829
