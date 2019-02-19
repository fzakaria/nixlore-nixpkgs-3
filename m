From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.5.2 -> 5.6.0
Date: Tue, 19 Feb 2019 15:21:47 +0000
Message-ID: <56041.c465173753@nixpkgs.nixlore.dev>
In-Reply-To: <56041@nixpkgs.nixlore.dev>
References: <56041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56041#issuecomment-465173753
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok to merge it.

I don't use Paraview anymore on a daily basis. On my "new" machine, NixOS (nixpkgs-unstable) with nouveau driver, I got the following error:
`vtkXOpenGLRenderWindow (0x3f213e0): Unable to find a valid OpenGL 3.2 or later implementation. Please update your video card driver to the latest version. If you are using Mesa please make sure you have version 11.2 or later and make sure your driver in Mesa supports OpenGL 3.2 such as llvmpipe or openswr.`
