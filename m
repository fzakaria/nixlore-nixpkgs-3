From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdvi isn't packaged with the new texlive infrastructure
Date: Fri, 18 Dec 2015 18:02:33 +0000
Message-ID: <11816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11816
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried

```
self.texlive.combine { inherit (self.texlive) scheme-medium xdvi; };
```

etc., but I did not manage to get my hands on an `xdvi` executable. Can I install that tool somehow with the new texlive infrastructure?

Cc: @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11816
