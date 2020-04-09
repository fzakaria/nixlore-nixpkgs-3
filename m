From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: update to 2020-03-28
Date: Thu, 09 Apr 2020 11:58:05 +0000
Message-ID: <83758.r390727349@nixpkgs.nixlore.dev>
In-Reply-To: <83758@nixpkgs.nixlore.dev>
References: <83758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83758#pullrequestreview-390727349
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This need to be wrapped with `wrapQtAppsHook`. See this issue for details #65399 
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
