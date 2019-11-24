From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The undervolt module needs warnings
Date: Sun, 24 Nov 2019 11:55:08 +0000
Message-ID: <74029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74029
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The undervolt module is potentially damaging to hardware when misconfigured.
The module description needs an appropriate warning informing users that they are taking a risk when enabling it (even though I think it's fairly obvious that's the case).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: undervolt
# a list of nixos modules affected by the problem
module: services.undervolt
```

cc @Vodurden

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74029
