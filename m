From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VimOutliner hoist plugin doesn't do anyrhing.
Date: Thu, 03 Dec 2015 18:13:35 +0000
Message-ID: <11437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11437
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My config has:

```
let g:vo_modules_load = "checkbox:tags:smart_paste:newhoist"
let maplocalleader = ',,'
```

When I do `,,h`, nothing happens. 
The other `,,` mappings work, also (some of) those related to optional plugins.
For example: `,,cb`, which uses the checkbox plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11437
