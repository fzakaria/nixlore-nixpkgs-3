From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update/Improve ati_unfree.
Date: Mon, 22 Sep 2014 08:29:03 +0000
Message-ID: <4185.c56343365@nixpkgs.nixlore.dev>
In-Reply-To: <4185@nixpkgs.nixlore.dev>
References: <4185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4185#issuecomment-56343365
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker 
Good question. I'm not entirely sure, and I have no hardware to test it on.

My understanding is that it should work with 3.12+ nixos kernels, providing that the radeon card is support by the ati_unfree driver (if not we can probably just add an older driver). I'm not sure how the kernel handles the switching though. Something to test if someone has the hardware lying around.
