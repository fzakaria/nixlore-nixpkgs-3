From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of all supported video drivers?
Date: Mon, 10 Apr 2017 19:28:43 +0000
Message-ID: <24801.c293053689@nixpkgs.nixlore.dev>
In-Reply-To: <24801@nixpkgs.nixlore.dev>
References: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801#issuecomment-293053689
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's currently no way to just get the list of meaningful values, and the module doesn't even check that what you pass is meaningful (!).  The nixos modules for this certainly want improvements and I do have some ideas from past, but there's just been too little time...

The option affects multiple things: kernel modules (incl. blacklist), X server modules, and `/run/opengl-drivers*` containing implementations of various stuff (OpenGL, VDPAU, OpenCL).
