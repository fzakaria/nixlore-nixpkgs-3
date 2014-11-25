From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Tue, 25 Nov 2014 11:33:10 +0000
Message-ID: <5051.c64386996@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-64386996
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat afaik vbox has no opengl library, but it has dri and xorg module... so I think lib/dri should be merged somehow with mesa + vbox
