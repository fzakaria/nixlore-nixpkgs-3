From: "mdnix" <mdnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topf: init at 0.7.0
Date: Wed, 04 Nov 2026 21:48:06 +0000
Message-ID: <559285.c6642962328@nixpkgs.nixlore.dev>
In-Reply-To: <559285@nixpkgs.nixlore.dev>
References: <559285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559285#issuecomment-6642962328
X-GitHub-Login: mdnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104214806.rVi4oFSIFDwvDE1stpKIxEYgd-vX_xoZJ7DAoaoY_Po@z>

Thanks @AlienAscension for the info. I just bumped it to 0.6.2. Instead of `buildGoModule.override { go = go_1_27; }`, I used `buildGo127Module`.

cc @gaelj @ddogfoodd kindly asking for another re-review :) 
Would be great to get this merged.
