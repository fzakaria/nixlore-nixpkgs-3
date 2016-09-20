From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "systemctl start TAB-TAB" not working
Date: Tue, 20 Sep 2016 19:18:26 +0000
Message-ID: <18797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ sudo systemctl start influ<TAB-TAB>Unit tmp.mount could not be found.
Unit tmp.mount could not be found.
^C
```
`sudo systemctl status <TAB-TAB>` works though.
## Technical details
- System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18797
