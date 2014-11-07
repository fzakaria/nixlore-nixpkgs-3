From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch for wreq 0.2 to work with lens 4.5
Date: Fri, 07 Nov 2014 11:06:17 +0000
Message-ID: <4856.c62128265@nixpkgs.nixlore.dev>
In-Reply-To: <4856@nixpkgs.nixlore.dev>
References: <4856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4856#issuecomment-62128265
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't commit a patch to the Nixpkgs repository that's available for download. Instead, use `fetchpatch` or `fetchurl` to retrieve the patch from Github. These patch files have a tendency to lie around in the directory tree even after they're no longer used.
