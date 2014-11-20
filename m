From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Thu, 20 Nov 2014 13:00:02 +0000
Message-ID: <5051.c63804037@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-63804037
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I run gnome3 on vbox, opengl works just fine using llvmpipe I think or something like that. But that vboxvideo_dri maybe makes use of the host graphics card somehow, not sure. 

I think it may be worth adding it to `/run/opengl-driver/lib/dri` and see what happens.
