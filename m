From: "noqqe" <noqqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mlmmj: fixing reply-to field in customheaders
Date: Fri, 11 Sep 2015 12:30:17 +0000
Message-ID: <9793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9793
X-GitHub-Login: noqqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

currently, the customheaders will be generated the other way around

```
cat /var/spool/mlmmj/k4cg.org/k4cg/control/customheaders
List-Id: k4cg
Reply-To: k4cg.org@k4cg
```

The following commit fixes that behavoir.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9793
base-commit: d5505ae75732b3313015804b915aca30746767cd
