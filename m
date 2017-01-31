From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Tue, 31 Jan 2017 19:09:54 +0000
Message-ID: <22304.c276460339@nixpkgs.nixlore.dev>
In-Reply-To: <22304@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#issuecomment-276460339
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat would be cool!

BTW (offtopic, teaser) I have an in-progress branch that moves us to libglvnd completely (so `mesa_noglu` is used only for drivers and `libOSMesa`). However I'll hold it until some other distro makes this move and irons the wrinkles (IIRC Fedora already started) -- Mesa still doesn't support EGL and GLES via libglvnd, and even GLX is still very fresh.

Hopefully when AMDGPU-PRO also moves to `libglvnd` we can finally get rid of `LD_LIBRARY_PATH`!
