From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R arrow package
Date: Wed, 04 Mar 2020 20:40:33 +0000
Message-ID: <81761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81761
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The Apache Arrow serialization library for R.

**Metadata**

* homepage URL: https://arrow.apache.org/docs/r/
* source URL: https://github.com/apache/arrow
* license: apache2
* platforms: unix, linux, darwin, ...

There is already `rPackages.arrow` but it's missing runtime libraries. Attempting to use it gives an error:

```
> arrow::read_feather('my.feather')
Error in io___MemoryMappedFile__Open(path, mode) : 
  Cannot call io___MemoryMappedFile__Open(). Please use arrow::install_arrow() to install required runtime libraries. 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81761
