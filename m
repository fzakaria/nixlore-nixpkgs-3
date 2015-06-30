From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser ":help" does not work
Date: Tue, 30 Jun 2015 06:03:06 +0000
Message-ID: <8568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8568
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I type ":help" in qutebrowser (on NixOS, latest master yesterday):

```
Unable to load page

Problem occurred while loading the URL qute://help/index.html

This most likely means the documentation was not generated properly. If you are
running qutebrowser from the git repository, please run scripts/asciidoc2html.py. If
you're running a released version this is a bug, please use :report to report it.
```

(I figure this is a nixpkgs packaging issue, so I'm not doing ":report".)

The funny thing is that the help is there on first startup.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8568
