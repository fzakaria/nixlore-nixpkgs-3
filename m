From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d fatal error on startup
Date: Wed, 28 Apr 2021 20:12:17 +0000
Message-ID: <71752.c828745630@nixpkgs.nixlore.dev>
In-Reply-To: <71752@nixpkgs.nixlore.dev>
References: <71752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71752#issuecomment-828745630
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue. An alternative solution is to downgrade your reported OpenGL version as follows
```
MESA_GL_VERSION_OVERRIDE=3.0 sweethome3d
```
I tried a variety of versions and it seems sweethome3d of java's head explodes for reasons unclear if mesa reports an OpenGL version ≥ 3.1.
