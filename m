From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfda: init at 0.2.1
Date: Wed, 06 Nov 2019 13:17:52 +0000
Message-ID: <72875.r312411633@nixpkgs.nixlore.dev>
In-Reply-To: <72875@nixpkgs.nixlore.dev>
References: <72875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72875#pullrequestreview-312411633
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does it work for you?
When I try to start it, it fails to find the QT plugins:

```
> ./result/bin/pyfdax
[   INFO] [pyfda.pyfda_rc:191] Using 'DejaVu Sans' font.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

fish: “./result/bin/pyfdax” terminated by signal SIGABRT (Abort)
```

See:  https://nixos.org/nixpkgs/manual/#sec-language-qt
