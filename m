From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to view ofBorg logs
Date: Thu, 07 Nov 2019 22:33:11 +0000
Message-ID: <73005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I noticed recently that I can no longer view logs from ofBorg

it will just say:
```
socket created...
Connected...
Subscribing to "nixos/nixpkgs.71007"...
```

but never produce logs

**To Reproduce**
https://github.com/NixOS/nixpkgs/pull/71007/checks?check_run_id=261758076 then click "view more details on ofBorg"

or direct link https://logs.nix.ci/?key=nixos/nixpkgs.71007&attempt_id=989f3123-d89d-4ff6-ac03-d0df06829cd9

**Expected behavior**
Able to view log

cc @FRidh @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73005
