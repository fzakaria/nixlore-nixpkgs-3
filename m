From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Add isPc helper to replace (isi686 || isx86_64)
Date: Fri, 15 May 2015 08:40:31 +0000
Message-ID: <7846.c102320139@nixpkgs.nixlore.dev>
In-Reply-To: <7846@nixpkgs.nixlore.dev>
References: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846#issuecomment-102320139
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isX86` is probably the most accurate. `isIntelArch` isn't since there are other Intel architectures (Itanium, i960, ...).
