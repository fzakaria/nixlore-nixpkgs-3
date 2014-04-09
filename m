From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtxc_dxtn_s2tc: free s3tc implementation
Date: Wed, 09 Apr 2014 21:47:20 +0000
Message-ID: <2194.c40020651@nixpkgs.nixlore.dev>
In-Reply-To: <2194@nixpkgs.nixlore.dev>
References: <2194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2194#issuecomment-40020651
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't read it all... typically decompression isn't used, as HW does that. So probably the only disadvantage is a slightly lower quality.

I think we should link the lib from mesa driver output, so it gets used (I'll do the change after merge). I'm not sure how it's with proprietary drivers, but I suppose they provide the texture-compression extension in some other way.
