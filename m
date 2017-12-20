From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost166: init at 1.66.0
Date: Wed, 20 Dec 2017 12:49:47 +0000
Message-ID: <32832.c353054746@nixpkgs.nixlore.dev>
In-Reply-To: <32832@nixpkgs.nixlore.dev>
References: <32832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32832#issuecomment-353054746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed only after merging #32414 but the enableNumpy flag should be added to the function declaration. That way, it would still be possible to create a build with numpy disabled.
