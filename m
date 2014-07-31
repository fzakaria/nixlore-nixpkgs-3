From: "vvanpo" <vvanpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] plan9port:
Date: Thu, 31 Jul 2014 04:46:59 +0000
Message-ID: <3416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3416
X-GitHub-Login: vvanpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
- Update to 20140306
- Fixed libXt dependency.  The compiler could not find X11/IntrinsicP.h, even though it is available through the nix store.  I think there must be some issue with the 9c compiler being used and not obeying the CFLAGS that nix is supposed to pass.  There are probably other dependencies I'm missing, but 9c found in my /usr/include.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3416
base-commit: a03ec2692b5a1559d14583a26f346a762ed0757e
