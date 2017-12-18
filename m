From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce.xfdesktop: appending bug fix
Date: Mon, 18 Dec 2017 18:13:13 +0000
Message-ID: <32204.c352512123@nixpkgs.nixlore.dev>
In-Reply-To: <32204@nixpkgs.nixlore.dev>
References: <32204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204#issuecomment-352512123
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somewhat worrisome:

```
output path ‘/nix/store/yrap184by45n26dsix6j1ijl65syihpb-patch?id=157f5b55cfc3629d595ef38984278de5915aac27’ has sha256 hash ‘0ki7hnyfpz7bdmsxqnm9qvyk040iyv1fawnhzfbyyzrh4nc5jd3x’ when ‘07yvhci0yccbxnqymh2cf49j8yc0jsw147mnjzw9iy4kghj2rqxj’ was expected
killing process 12775
cannot build derivation ‘/nix/store/ylgxzzx3jqvmw7aqg24k8c3p4jxipqm5-xfdesktop-4.12.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ylgxzzx3jqvmw7aqg24k8c3p4jxipqm5-xfdesktop-4.12.3.drv’ failed
```

Hopefully Xfce patch digests don't change.
