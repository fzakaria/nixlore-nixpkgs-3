From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Tue, 02 May 2017 01:00:21 +0000
Message-ID: <25075.c298471690@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-298471690
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it is, BUT in this case we don't have any of the firmware files for the NV110 family so I don't know if that's a case of them being called something else.

In my case (GK107), it was exactly what I did:
https://github.com/NixOS/nixpkgs/pull/25075/files#diff-8d5aad77f256d1c21742a3bc2f6a3e49R12

We have the following firmware files available:
nv98, nva3, nva5, nva8, nvaa, nvac, nvaf, nvc0, nvc1, nvc3, nvc4, nvc8, nvce, nvcf, nvd7, nvd9, nve4, nve6, nve7, nvf0, nvf1, nv106, nv108

But looking at the dates of the release, the Maxwell cards were released after the driver version we're using. I'll see if we can find a newer one.
