From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: clean up metadata
Date: Wed, 06 Nov 2019 18:57:57 +0000
Message-ID: <72921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72921
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The packages with the Attribute name

- lutris
- lutris-free

have no metadata.

Source: https://nixos.org/nixos/packages.html?channel=nixos-19.09&query=lutris

That leads to errors such as that repology don't recognizes the version:

```
2019-11-04 12:09:38   lutris-free: ERROR: cannot extract version from "lutris"
2019-11-04 12:09:38   lutris: ERROR: cannot extract version from "lutris"
```

So people don't find nixpkgs in this list: https://repology.org/project/lutris/versions

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lutris
# a list of nixos modules affected by the problem
module:
```

cc @chiiruno

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72921
