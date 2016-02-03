From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre: Missing Qt plugin "headless"
Date: Wed, 03 Feb 2016 10:25:20 +0000
Message-ID: <12793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12793
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When conversion of any format epub to mobi format in calibre fails with

```
This application failed to start because it could not find or load the Qt platform plugin "headless".
```

[Full log](https://gist.github.com/pstn/49b690d5e0a7afff6305)
I played around with the `qtPlugins` option in nixos but I couldn't get it to load this specific plugin since the option is pretty undocumented and I also don't believe that this would be a proper fix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12793
