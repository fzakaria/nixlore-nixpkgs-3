From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrogen-unstable: init at 1.0.0-beta2
Date: Mon, 20 Apr 2020 10:04:58 +0000
Message-ID: <85454.c616445897@nixpkgs.nixlore.dev>
In-Reply-To: <85454@nixpkgs.nixlore.dev>
References: <85454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85454#issuecomment-616445897
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build this with ``nix-review pr 85454`` and run it with ``./results/hydrogen-unstable/bin/hydrogen``, I get:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
