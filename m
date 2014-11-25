From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Tue, 25 Nov 2014 12:43:24 +0000
Message-ID: <5051.c64393958@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-64393958
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: try picking 11dbabea3f45c7. It's not a very nice solution, and I think the whole `videoDrivers` business would need a big overhaul. (Mistyped drivers are not detected, OpenGL and some other things won't work as expected if multiple drivers are specified, etc.)
