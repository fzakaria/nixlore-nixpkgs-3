From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Thu, 02 Jun 2016 05:51:41 +0000
Message-ID: <9250.c223201722@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-223201722
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something that wasn't obvious to me before trying this out, is that the nixup-managed profile destructively replaces the default user profile - so any packages that have been installed through `nix-env -i` will vanish
