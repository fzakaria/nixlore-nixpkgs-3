From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncplay: 1.6.4 -> 1.6.4a, and upgrade dependency from Qt4 to Qt5
Date: Thu, 19 Dec 2019 17:20:44 +0000
Message-ID: <63882.c567582409@nixpkgs.nixlore.dev>
In-Reply-To: <63882@nixpkgs.nixlore.dev>
References: <63882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63882#issuecomment-567582409
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, I can't run it because of:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
