From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: No module named unrardll
Date: Mon, 27 Apr 2020 23:01:16 +0000
Message-ID: <86152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86152
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to view cbr files (for example), I get the following Python error:
```
ImportError: No module named unrardll
```

I installed the package with the flag `unrarSupport = true`, I'm using Nixos 20.03 on nixpkgs-unstable. 

@domenkozar @pSub @AndersonTorres 

Maybe I didn't install the package correctly, I'm using a custom overlay where I overrided the `super.calibre`, it seems legit to me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86152
