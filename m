From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify crashes: libGL.so.1 missing symbol drmGetDevices2
Date: Fri, 16 Jun 2017 09:59:54 +0000
Message-ID: <26617.c308985957@nixpkgs.nixlore.dev>
In-Reply-To: <26617@nixpkgs.nixlore.dev>
References: <26617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26617#issuecomment-308985957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can most likely be worked around by updating the failing packages to your nixos version.  Handling impurities is just difficult.  Ref: https://github.com/NixOS/nixpkgs/issues/16779
