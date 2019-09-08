From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 08 Sep 2019 18:37:03 +0000
Message-ID: <66601.c529230161@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-529230161
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu 

> Took a look though nothing much as it's still broken. Just a random thought from my head but it might be because it's choosing `libGLX_mesa` instead of `libGLX_nvidia`.

Strange. When I do strace on glxgears, I see it calling libGLX_nvidia, and in general it seem to work when reading strace logs and comparing to vkcube running on nvidia or glxgears running on intel, but there is no image...
