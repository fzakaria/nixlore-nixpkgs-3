From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] chromium: build with gcc7
Date: Thu, 12 Apr 2018 07:20:39 +0000
Message-ID: <38799.c380704066@nixpkgs.nixlore.dev>
In-Reply-To: <38799@nixpkgs.nixlore.dev>
References: <38799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38799#issuecomment-380704066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38799&attempt_id=2060bbe1-fcd7-456a-b9f0-431e4c3b8048)

Attempted: chromium

Partial log (click to expand)
```
checking for references to /tmp/nix-build-chromium-65.0.3325.162.drv-0 in /nix/store/7y42qxqwryn5xrh58abw91xq34jpqvhs-chromium-65.0.3325.162...
shrinking RPATHs of ELF executables and libraries in /nix/store/6cqxjqd8hpaxkq808jbrmin2p6883h98-chromium-65.0.3325.162-sandbox
shrinking /nix/store/6cqxjqd8hpaxkq808jbrmin2p6883h98-chromium-65.0.3325.162-sandbox/bin/__chromium-suid-sandbox
stripping (with flags -S) in /nix/store/6cqxjqd8hpaxkq808jbrmin2p6883h98-chromium-65.0.3325.162-sandbox/bin
patching script interpreter paths in /nix/store/6cqxjqd8hpaxkq808jbrmin2p6883h98-chromium-65.0.3325.162-sandbox
checking for references to /tmp/nix-build-chromium-65.0.3325.162.drv-0 in /nix/store/6cqxjqd8hpaxkq808jbrmin2p6883h98-chromium-65.0.3325.162-sandbox...
building path(s) ‘/nix/store/7nqgngq76s7rznm1g62dn955snp8wwyq-chromium-65.0.3325.162-sandbox’, ‘/nix/store/ykj4lbdzs3gnp9k8474x0dy7b96m2raw-chromium-65.0.3325.162’
'/nix/store/7nqgngq76s7rznm1g62dn955snp8wwyq-chromium-65.0.3325.162-sandbox' -> '/nix/store/6cqxjqd8hpaxkq808jbrmin2p6883h98-chromium-65.0.3325.162-sandbox'
'/nix/store/lavc9y45p60fpgnrqlcahkxc3rv3rrah-chromium-browser.desktop/share/applications/chromium-browser.desktop' -> '/nix/store/ykj4lbdzs3gnp9k8474x0dy7b96m2raw-chromium-65.0.3325.162/share/applications/chromium-browser.desktop'
/nix/store/ykj4lbdzs3gnp9k8474x0dy7b96m2raw-chromium-65.0.3325.162
```
