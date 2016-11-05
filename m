From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cjdns v17.3 -> v18
Date: Sat, 05 Nov 2016 10:13:34 +0000
Message-ID: <20147.c258602547@nixpkgs.nixlore.dev>
In-Reply-To: <20147@nixpkgs.nixlore.dev>
References: <20147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20147#issuecomment-258602547
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github `/archive/` URLs don't have stable hashes, unfortunately, similarly to most other services that generate archives on-demand. We've got tools for this that fix the hash _unpacked_ archives: `fetchzip` and specific instance `fetchFromGitHub`. EDIT: and there's `fetchpatch` for patches.
