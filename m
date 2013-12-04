From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Request to remove ruby 1.8 from the tree
Date: Wed, 04 Dec 2013 03:18:32 +0000
Message-ID: <1322.c29774909@nixpkgs.nixlore.dev>
In-Reply-To: <1322@nixpkgs.nixlore.dev>
References: <1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1322#issuecomment-29774909
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think removing ruby18 is a good idea, it sitll may be useful to 
someone for legacy stuff, since ruby19 is not backwards-compatible. Fixing our 
packages to not use it is something that definitely makes sense.
