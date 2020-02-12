From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 12 Feb 2020 12:09:21 +0000
Message-ID: <63708.c585176004@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-585176004
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unfortunate that LTO (and even -O3) breaks so many packages. It shouldn't by design, but projects like these help upstream find bugs so less workarounds are needed in the future.

Does it break so many packages though? Clear Linux is already having a large package repository and it doesn't appear to be causing that many issues.

I agree though that the sooner we find the breakages with LTO/O3 the sooner they can be fixed. Nixos already has great infrastructure in place to support patching of packages anyways.

Personally I would like to see a distribution of NixOS with the same flags/adjustments that Clear Linux (or similar) uses. This of course would be opt in however in my eyes its well worth the effort considering the majority of desktop/laptop users would benefit from such a patchset.
