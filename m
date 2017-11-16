From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Thu, 16 Nov 2017 19:53:10 +0000
Message-ID: <31551.c345043223@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-345043223
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I fixed the hash issue and re-tested (rebased on master), all successfully downloaded and built.

I added BSD3 to the license, but since the blobs being downloaded are unfree I left that in as well.
