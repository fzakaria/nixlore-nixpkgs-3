From: "damienleone" <damienleone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Wed, 13 Jun 2018 00:11:45 +0000
Message-ID: <39149.c396773293@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-396773293
X-GitHub-Login: damienleone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention that the error reported by dlerror() is:

> libxcb-glx.so.0: cannot open shared object file: No such file or directory
