From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutableUsers is named confusingly
Date: Mon, 10 Aug 2015 16:53:20 +0000
Message-ID: <9192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9192
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't know if "true" means NixOS can mutate users, or if you can do it yourself.
Something like users.declarative would be more clear I think.

@cillianderoiste also said he found the name confusing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9192
