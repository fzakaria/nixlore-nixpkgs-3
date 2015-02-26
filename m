From: "jmoggr" <jmoggr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysqlWorkbench failing to build
Date: Thu, 26 Feb 2015 20:50:52 +0000
Message-ID: <6579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6579
X-GitHub-Login: jmoggr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for mysqlWorkbench stops part way through with this error:

```
make[3]: *** [recordset_text_storage.lo] Error 1
make[3]: Leaving directory `/tmp/nix-build-mysql-workbench-5.2.47.drv-0/mysql-workbench-gpl-5.2.47-src/backend/wbpublic'
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory `/tmp/nix-build-mysql-workbench-5.2.47.drv-0/mysql-workbench-gpl-5.2.47-src/backend'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-mysql-workbench-5.2.47.drv-0/mysql-workbench-gpl-5.2.47-src'
make: *** [all] Error 2
builder for ‘/nix/store/3wn18bn045f038hy0h7pvri3hk9085yw-mysql-workbench-5.2.47.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/gh0x65k0y046hflfck3xw6amz03g8fym-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/qvj2fi7k4b4szd3j2mcd0bkjrx72zai7-nixos-15.05pre58123.9775f46.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/qvj2fi7k4b4szd3j2mcd0bkjrx72zai7-nixos-15.05pre58123.9775f46.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6579
