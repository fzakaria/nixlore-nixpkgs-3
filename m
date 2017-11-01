From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gconf gsettings-schema-convert has /usr/bin/env in shebang, can't be used inside a sandbox
Date: Wed, 01 Nov 2017 12:22:52 +0000
Message-ID: <31083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31083
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ head -1 /nix/store/hl4112lax47z208qw3v2qvzkfqajxd2g-gconf-3.2.6/bin/gsettings-schema-convert
#!/usr/bin/env python
```

Just for reference, will send PR soon.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31083
