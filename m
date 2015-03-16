From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyrus_sasl pkgconfig is broken
Date: Mon, 16 Mar 2015 07:56:44 +0000
Message-ID: <6827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6827
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Variable 'exec_prefix' not defined in '/nix/store/4qavw8p26qya69ijw5pic657ijf0cdsk-cyrus-sasl-2.1.26/lib/pkgconfig/libsasl2.pc'
```

macports patch: https://trac.macports.org/browser/trunk/dports/security/cyrus-sasl2/files/patch-libsasl2.pc.in.diff?rev=114886

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6827
