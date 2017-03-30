From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve error message for (faulty) list in `buildInputs`
Date: Thu, 30 Mar 2017 04:29:00 +0000
Message-ID: <24462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24462
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Issue described in
http://unix.stackexchange.com/questions/350997/in-a-new-nixos-derivation-based-on-a-binary-distribution-why-am-i-getting-an-e?stw=2

The error message should be: 
```
'buildInputs' should contain only derivations. 'xorg' is a set, no a derivation 
```
Though I don't know how to introspect code and get that `xorg` string.

I've hit this kind of problem myself several times in a past.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24462
