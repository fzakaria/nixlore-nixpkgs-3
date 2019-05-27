From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Android_studio_can=E2=80=99t_open_docs_in_external_browser_?= =?utf-8?q?b/c_of_FHSenv?=
Date: Mon, 27 May 2019 20:30:58 +0000
Message-ID: <29513.c496300340@nixpkgs.nixlore.dev>
In-Reply-To: <29513@nixpkgs.nixlore.dev>
References: <29513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29513#issuecomment-496300340
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick status update:

> 1) `PATH` is crippled

This is fixed now: #61839

> 2) The X server is not visible.

One can launch X11 applications (see my previous comment).

> 3) Chromium cannot access it’s suid wrappers when executed and crashes. This can be validated from the terminal inside Android Studio.

Still a problem (TODO) - I'll try to have another look at the current situation soon.
