From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tidy: manpage section for long options is not complete
Date: Thu, 13 Oct 2016 13:09:53 +0000
Message-ID: <19513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19513
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `OPTIONS` section in the second part of the manpage is missing the options. Maybe they are generated in the Makefile somehow?

```
OPTIONS
   HTML, XHTML, XML options:
   Diagnostics options:
   Pretty Print options:
   Character Encoding options:
   Miscellaneous options:
```

cc @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19513
