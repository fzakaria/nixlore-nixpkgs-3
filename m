From: "zeroware" <zeroware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use httplib2 with ansible on darwin
Date: Fri, 30 Oct 2015 14:01:47 +0000
Message-ID: <10720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10720
X-GitHub-Login: zeroware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to use the URI module (core ansible module) I get the following error : 

```
httplib2 is not installed
```

I'm using nix from master on OSX 10.11 with ansible 1.9.4 (from nixpkgs.ansible)
This is what I already tried without success : 

`pip install httplib2` : permission denied error
`nix-env -iA nixpkgs.python27Packages.httplib2` : problem still there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10720
