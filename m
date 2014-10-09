From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Switch to kde 4.14 and remove 4.12
Date: Thu, 09 Oct 2014 14:21:41 +0000
Message-ID: <4436.c58516338@nixpkgs.nixlore.dev>
In-Reply-To: <4436@nixpkgs.nixlore.dev>
References: <4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4436#issuecomment-58516338
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you delete `kde4_next`, it will cause breakage for people that have it defined in their `/etc/nixos/configuration.nix`. Not sure if that's acceptable although this is for desktop systems, not servers, and kde4_next is about being on the bleeding edge, so I'm ok with that.
