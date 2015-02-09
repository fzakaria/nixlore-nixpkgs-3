From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 16:31:04 +0000
Message-ID: <6166.c73539666@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73539666
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin, I believe everyone agrees that `staging` isn't merged frequently enough. My suggestion is that we make an effort to change that, i.e. we make sure it gets merged at least once or twice a month. I'll begin by taking the responsibility for merging the branch we have right now (just posted to nix-dev about it).

This should allow us a work flow where  individual patches are tested (possibly in separate Hydra jobs) and moved to staging once we're confident they work. And then, it shouldn't take more than 5-7 days to have them in master. If it turns out that this precedure doesn't work for some reason, then we'll figure out something else. But I would like to give a shot. We, as a community, really need a working scheme for updating stdenv.
