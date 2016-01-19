From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ec2 tools cannot be installed
Date: Tue, 19 Jan 2016 09:10:16 +0000
Message-ID: <12466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12466
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/wiki/NixOS_on_Amazon_EC2

says that we can install ec2-api-tools via
`nix-env -i ec2-api-tools`
, but I get:

```
nix-env -i ec2-api-tools                                                                                                                                                                                                                        master
error: selector ‘ec2-api-tools’ matches no derivations
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12466
