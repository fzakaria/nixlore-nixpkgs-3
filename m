From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 3.14 requires new fontconfig
Date: Tue, 23 Sep 2014 13:32:22 +0000
Message-ID: <4232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4232
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per pango expression:

```
name = "pango-1.32.5"; #.6 and higher need fontconfig-2.11.* which is troublesome
```

However now newer gtk requires pango 1.36. Any ideas how can we work on upgrading fontconfig? @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4232
