From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rxvt_unicode: add some plugins and a wrapper
Date: Wed, 22 Oct 2014 23:00:30 +0000
Message-ID: <4626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4626
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some rxvt plugins and a wrapper to use them. You can use it with, for example:

```
      rxvt_unicode_wrapper = rxvt_unicode_wrapper.override {
        plugins = [ urxvt_perls urxvt_tabbedex ];
      };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4626
base-commit: efea92de19b21e62fd6e416ebcade0ec088941ce
