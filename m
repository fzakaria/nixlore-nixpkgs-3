From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: common-updater-scripts: add fetchgit support
Date: Wed, 13 Mar 2019 23:26:01 +0000
Message-ID: <57610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to update some package that uses `fetchgit`, it fails.

```ShellSession
$ update-source-version volume_key 0.3.12
error: attribute 'urls' missing, at (string):1:37
update-source-versions: error: Couldn't evaluate source url from 'volume_key.name'!
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57610
