From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 14:25:36 +0000
Message-ID: <32954.c353607855@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353607855
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra That incurs additional maintenance, with `fetchpatch` approach we would be able to update glibc to new patchlevel automatically, just by running a script.
