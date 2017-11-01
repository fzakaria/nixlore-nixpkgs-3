From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torcs,nvidia -- libGL error: unable to load driver: swrast_dri.so
Date: Wed, 01 Nov 2017 21:55:31 +0000
Message-ID: <30749.c341255060@nixpkgs.nixlore.dev>
In-Reply-To: <30749@nixpkgs.nixlore.dev>
References: <30749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30749#issuecomment-341255060
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have exactly same run-time error message while running nixos.asymptote as I described in this [issue](https://github.com/NixOS/nixpkgs/issues/31097):

    libGL error: unable to load driver: swrast_dri.so
    libGL error: failed to load driver: swrast
    freeglut (asy):  ERROR:  Internal error <FBConfig with necessary capabilities not found> in function fgOpenWindow

I am using nvidia drivers.
