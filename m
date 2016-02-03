From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Let the kernel build system strip modules
Date: Wed, 03 Feb 2016 09:37:41 +0000
Message-ID: <12778.c179125191@nixpkgs.nixlore.dev>
In-Reply-To: <12778@nixpkgs.nixlore.dev>
References: <12778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12778#issuecomment-179125191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The total `du` is still ~59 MB for me, although it seems the sizes of the files did change slightly. This PR made a difference of 100&ndash;150 kB for me.
