From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: w3m: fails to build with mouseSupport
Date: Fri, 04 Sep 2015 00:42:22 +0000
Message-ID: <9652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9652
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with this error:

```
terms.o: In function `do_getch':
/tmp/nix-build-w3m-0.5.3.drv-0/w3m-0.5.3/terms.c:1915: undefined reference to `Gpm_Wgetch'
```

Full log [here](http://nixpaste.lbr.uno/9ENnSW4r?sh)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9652
