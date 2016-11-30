From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Wed, 30 Nov 2016 07:25:30 +0000
Message-ID: <20780.c263802298@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263802298
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sjmackenzie what do you think? 

@qknight That's some pretty neat nix code by @Ericson2314, and I learned a thing or two. Ultimately anything that provides an easy to maintain (optionally hydra compiled) binary for rust nightly is my solution, ideally whatever is created is of such a caliber that @Ericson2314 and everyone else doesn't have to write out-of-nixpkgs nix scripts for rust nightly, so many folks are doing this and it's a mess, rust nightly is a popular enough target to be supported in nixpkgs.
