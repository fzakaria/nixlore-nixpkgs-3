From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail drops OpenGL support
Date: Tue, 10 May 2022 08:05:58 +0000
Message-ID: <55191.c1122064299@nixpkgs.nixlore.dev>
In-Reply-To: <55191@nixpkgs.nixlore.dev>
References: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191#issuecomment-1122064299
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this is fixed with whitelisting `/run/opengl-drivers`. For me it worked :)

Fixed upstream https://github.com/netblue30/firejail/pull/5132
and downstream https://github.com/NixOS/nixpkgs/pull/171933
