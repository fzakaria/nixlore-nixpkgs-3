From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine service: add client mode implimentation
Date: Sat, 26 Mar 2016 17:43:32 +0000
Message-ID: <14222.c201904743@nixpkgs.nixlore.dev>
In-Reply-To: <14222@nixpkgs.nixlore.dev>
References: <14222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14222#issuecomment-201904743
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Should I be worried about preserving backwards compatibility then? If not, then my idea would be to create `services.iodined.servers` and `services.iodined.clients`, both as lists. This is similar to how OpenVPN does the same with `services.openvpn.servers`. This way multiple instances can be run with their own configurations, all still configured through `services.iodined`.
