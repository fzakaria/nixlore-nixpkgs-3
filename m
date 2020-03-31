From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Tue, 31 Mar 2020 15:21:56 +0000
Message-ID: <82959.c606694880@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-606694880
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora looks like your nixGL is working fine (based on the output of `glxInfo`). However it may be possible that `zoom` is doing some weird stuffs with the OpenGL environment. Could you open an issue with more details on nixGL issue tracker please?
