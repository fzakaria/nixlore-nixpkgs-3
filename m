From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS snapper integration
Date: Thu, 06 Jul 2017 06:46:58 +0000
Message-ID: <27154.c313310833@nixpkgs.nixlore.dev>
In-Reply-To: <27154@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154#issuecomment-313310833
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will transform the TODO into a description for the user, because he or she needs to create the .snapshot subvolume. Next problem I detected is following. Snapper also allows a path to a subvolume which is not a mount point. I will change my proposal to point that out.
One thing more I need to do, Snapper allows filters, which are applied to diff listings.
