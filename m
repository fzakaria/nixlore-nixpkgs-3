From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: upgrade to 2.71, fixed dnsmasq module
Date: Fri, 04 Jul 2014 05:13:59 +0000
Message-ID: <3167.c48009593@nixpkgs.nixlore.dev>
In-Reply-To: <3167@nixpkgs.nixlore.dev>
References: <3167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3167#issuecomment-48009593
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I figured as much. It just doesn't make sense if users of non-nixos distros need to bring in all of systemd to build the derivation. I think we could make the argument that dnsmasq is really only used on nixos though.
