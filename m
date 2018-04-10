From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Tue, 10 Apr 2018 07:44:49 +0000
Message-ID: <37908.c380006311@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-380006311
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>OC requires OpenGL 3.2, but there is only OpenGL ES available there.

Not necessarily. There's no technical reason a PCIe graphics card couldn't be used with an ARM board, or for the graphics drivers for whatever built-in graphics acceleration there is not to support OpenGL. I'll rerun the builds so I can see the logs for arm and maybe fix the build if it's easy.
