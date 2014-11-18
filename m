From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add package 'xml2'.
Date: Tue, 18 Nov 2014 21:17:18 +0000
Message-ID: <5040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5040
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides some tools for manipulating XML, HTML, and CSV in shell pipes. For example using the `xml2` tool we have

```
$ nix-env -f . -qa xml2 --xml --meta | xml2 | grep -A2 /items/item/meta/@name=homepage
/items/item/meta/@name=homepage
/items/item/meta/@type=string
/items/item/meta/@value=http://ofb.net/~egnor/xml2/
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5040
base-commit: 142c9d76d83d7fae4a823f781fd9cac25874c321
