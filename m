From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libarchive fails to configure on Mavericks
Date: Tue, 06 Jan 2015 16:29:40 +0000
Message-ID: <5608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5608
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build `libarchive` on Mavericks, I'm seeing the following configuration failure:

```
checking size of wchar_t... configure: error: in `/private/var/folders/sq/906k53jd3w7cd5rf9fpc0g_00000gn/T/nix-build-libarchive-3.1.2.drv-0/libarchive-3.1.2':
configure: error: cannot compute sizeof (wchar_t)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5608
