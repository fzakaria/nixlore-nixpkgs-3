From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Mon, 13 Jul 2020 01:00:34 +0000
Message-ID: <82959.c657306112@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-657306112
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this help?
```bash
export QT_XCB_GL_INTEGRATION=none
```
