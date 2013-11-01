From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inline documentation of functions
Date: Fri, 01 Nov 2013 12:46:59 +0000
Message-ID: <1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1158
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
13:40 < iElectric> niksnut: what is the best way to document functions and to get that into manual?
13:43 < __Sander__> iElectric: create an island grammar yourself and modify doxygen
13:44 < __Sander__> I believe doxygen also uses GNU bison
13:44 < __Sander__> so it's just a matter of taking nix's grammar and port it
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1158
