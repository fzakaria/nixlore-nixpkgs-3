From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient with ssl = true fails to connect
Date: Wed, 13 Jul 2016 11:01:40 +0000
Message-ID: <16914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16914
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
verify failed SSL connect attempt failed error:14090086:SSL routines:ssl3_get_server_certificate:certificate verify failed
```

Exact same configuration with ssl = false does work. 

NixOS 16.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16914
