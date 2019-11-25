From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-abc: 0.20.5 -> 0.20.6
Date: Mon, 25 Nov 2019 23:03:11 +0000
Message-ID: <74095.c558380211@nixpkgs.nixlore.dev>
In-Reply-To: <74095@nixpkgs.nixlore.dev>
References: <74095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74095#issuecomment-558380211
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, the gui needs a little bit more love. getting this error:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
