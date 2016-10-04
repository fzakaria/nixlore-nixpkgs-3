From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Riemann-tools: Riemann health daemon needs `ps`
Date: Tue, 04 Oct 2016 22:44:04 +0000
Message-ID: <19237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19237
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build NixOS with `services.riemann-tools.enableHealth = true;`, and journald ends up with a lot of log entries like this:

```
Oct 04 22:41:09 foo riemann-health[23216]: sh: ps: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19237
