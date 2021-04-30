From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Fri, 30 Apr 2021 00:49:35 +0000
Message-ID: <86257.c829722021@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-829722021
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deviant thanks for looking into this.

Yea, unfortunately I don't have a `~/.steam/root/ubuntu12_32/streaming_client` directory on my system, so I'm not really in a position to test this further. This may only be populated if you use the service. But I don't see the harm in adding additional paths to `LD_LIBRARY_PATH` which may be empty for some individuals, the linking logic should just move on to the next paths.

> I will note that even after all of this, I'm still not getting more than a [non-game, generic steam] loading screen— playing around with the firewall suggests that it actually needs more ports to be open than are documented. That belongs in another issue, though, and we can get to that once everyone can actually launch this at all.

:(
