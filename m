From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opengl: enable S3TC by default
Date: Sun, 15 Mar 2020 07:30:46 +0000
Message-ID: <82630.c599177700@nixpkgs.nixlore.dev>
In-Reply-To: <82630@nixpkgs.nixlore.dev>
References: <82630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82630#issuecomment-599177700
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Release notes for 17.3.0](https://www.mesa3d.org/relnotes/17.3.0.html) said:
> libtxc_dxtn is now integrated into Mesa. GL_EXT_texture_compression_s3tc and GL_ANGLE_texture_compression_dxt are now always enabled on drivers that support them

I believe this NixOS option should be deprecated, and we could probably even remove expressions for the two libraries.  _I don't feel strongly about backporting to 20.03._
