From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig warning when starting konsole
Date: Mon, 03 Apr 2017 14:19:23 +0000
Message-ID: <24596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24596
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ konsole
Fontconfig warning: line 146: blank doesn't take any effect anymore. please remove it from your fonts.conf
```
`/etc/fonts/fonts.conf` contains a <blank> section which should be removed to resolve this.
Version: 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24596
