From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leo-editor: 5.7.3 -> 6.2
Date: Sun, 29 Mar 2020 11:38:25 +0000
Message-ID: <83644.r383401086@nixpkgs.nixlore.dev>
In-Reply-To: <83644@nixpkgs.nixlore.dev>
References: <83644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83644#pullrequestreview-383401086
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ leo

import-jupyter-notebook requires nbformat package
setting leoID from os.getenv('USER'): 'user'
read only: /nix/store/r3wkdawi7b67fy5lyzfgavh44ndypyq5-leo-editor-6.2/share/leo-editor/leo/config/leoSettings.leo
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
