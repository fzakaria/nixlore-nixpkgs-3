From: "quamilek" <quamilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysqlWorkbench failing to build
Date: Mon, 16 Mar 2015 20:51:32 +0000
Message-ID: <6579.c81929942@nixpkgs.nixlore.dev>
In-Reply-To: <6579@nixpkgs.nixlore.dev>
References: <6579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6579#issuecomment-81929942
X-GitHub-Login: quamilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem

```
sqlide/recordset_text_storage.cpp:352:67:   required from here
./sqlide/sqlide_generics.h:235:15: warning: unused parameter 'x' [-Wunused-parameter]
make[3]: *** [recordset_text_storage.lo] Error 1
make[3]: Leaving directory `/tmp/nix-build-mysql-workbench-5.2.47.drv-0/mysql-workbench-gpl-5.2.47-src/backend/wbpublic'
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory `/tmp/nix-build-mysql-workbench-5.2.47.drv-0/mysql-workbench-gpl-5.2.47-src/backend'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-mysql-workbench-5.2.47.drv-0/mysql-workbench-gpl-5.2.47-src'
make: *** [all] Error 2
builder for ‘/nix/store/cfa6h117dc595r49l4wfp81zp5msfnky-mysql-workbench-5.2.47.drv’ failed with exit code 2
error: build of ‘/nix/store/cfa6h117dc595r49l4wfp81zp5msfnky-mysql-workbench-5.2.47.drv’ failed
```
