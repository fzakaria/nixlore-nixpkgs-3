From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mark as broken or remove keybase node.js client
Date: Mon, 15 Aug 2016 12:49:20 +0000
Message-ID: <17755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17755
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The old node.js client is not working anymore: every command fails with this error:

```
error: Upgrade is required! Please download v1.0.16 from https://keybase.io/download -- now with KBFS!
```
### Steps to reproduce

Try running : `keybase sign -m 'test'`

---

I think `keybase-go` should just replace `keybase`. Is there any reason while it's still there?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17755
