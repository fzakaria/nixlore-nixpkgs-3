From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: init at 1.0.8
Date: Fri, 02 Mar 2018 15:05:12 +0000
Message-ID: <35494.c369945252@nixpkgs.nixlore.dev>
In-Reply-To: <35494@nixpkgs.nixlore.dev>
References: <35494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35494#issuecomment-369945252
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asked folks on #nix-darwin and it seems we should disable Darwin support for now.  Thanks for giving it a try.  Here's what they said:

> we've had issues SDL-config on hydra before
if it's back we should fix that or disable the build otherwise it blocks one of the macs for ~10h with every rebuild
