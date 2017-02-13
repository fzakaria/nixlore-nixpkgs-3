From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install cookie_extractor
Date: Mon, 13 Feb 2017 09:24:12 +0000
Message-ID: <22731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22731
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gem install --user cookie_extractor
WARNING:  You don't have /home/foo/.gem/ruby/2.3.0/bin in your PATH,
          gem executables will not run.
Building native extensions.  This could take a while...
ERROR:  While executing gem ... (Errno::EROFS)
    Read-only file system @ dir_s_mkdir - /nix/store/733jqj11n16qfwkx1dvlzlv37awwgr33-ruby-2.3.1-p0/lib/ruby/gems/2.3.0/extensions/x86_64-linux
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22731
