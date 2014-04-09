From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtxc_dxtn_s2tc: free s3tc implementation
Date: Wed, 09 Apr 2014 21:35:09 +0000
Message-ID: <2194.c40019437@nixpkgs.nixlore.dev>
In-Reply-To: <2194@nixpkgs.nixlore.dev>
References: <2194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2194#issuecomment-40019437
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this in mind before, but I'm not sure how it's really used. I thought the games are distributed with s3tc-compressed textures, but this library does **not** decompress s3tc well. https://github.com/divVerent/s2tc/wiki/libtxc_dxtn#decompression
