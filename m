From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/libdap: fix hash
Date: Sat, 14 Mar 2020 05:23:19 +0000
Message-ID: <82521.c599013778@nixpkgs.nixlore.dev>
In-Reply-To: <82521@nixpkgs.nixlore.dev>
References: <82521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82521#issuecomment-599013778
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- a/README
+++ b/README
@@ -1,9 +1,11 @@
Please find the libdap4 API documentation here: https://opendap.github.io/libdap4/html/

+[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.3641778.svg)](https://doi.org/10.5281/zenodo.3641778)
+
 Updated for version 3.20.5
 
 Memory leaks. Minor bug fixes. Lots of work on CI.
 
 Updated for version 3.20.4

 Memory leak fixes and C++11 features
```
