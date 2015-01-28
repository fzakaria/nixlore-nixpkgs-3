From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can we make "mtr" use a setuid wrapper?
Date: Wed, 28 Jan 2015 20:01:40 +0000
Message-ID: <6034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6034
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the change would basically mean:

```
security.setuidPrograms = [ "mtr" ];
```

Is there anything speaking against this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6034
