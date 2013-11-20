From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a nix module for AMD Hybrid Graphics
Date: Wed, 20 Nov 2013 22:40:20 +0000
Message-ID: <1251.c28939132@nixpkgs.nixlore.dev>
In-Reply-To: <1251@nixpkgs.nixlore.dev>
References: <1251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1251#issuecomment-28939132
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my laptop still heats up a ton without the switch being turned off and the values reported by the switch all default to on, even on a 3.12 kernel. Regardless, even if this behavior was changed in 3.12, 3.10 users will still need a service like this if they want their hybrid graphics disabled.
