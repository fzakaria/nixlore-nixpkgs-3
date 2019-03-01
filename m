From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: 2.4.0 -> 2.4.1
Date: Fri, 01 Mar 2019 04:51:40 +0000
Message-ID: <56438.c468542051@nixpkgs.nixlore.dev>
In-Reply-To: <56438@nixpkgs.nixlore.dev>
References: <56438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56438#issuecomment-468542051
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to test this. I tried running the binary and I get this error message:
```
./results/qstopmotion/bin/qstopmotion
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
