From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify crashes: libGL.so.1 missing symbol drmGetDevices2
Date: Sat, 17 Jun 2017 08:12:05 +0000
Message-ID: <26617.c309201048@nixpkgs.nixlore.dev>
In-Reply-To: <26617@nixpkgs.nixlore.dev>
References: <26617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26617#issuecomment-309201048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/Nixpkgs tries hard to allow mixing different versions, but dependencies of impurely supplied libraries (such as libGL) are a tough nut.  We hope to overcome GPU-related ones via glvnd in future...
