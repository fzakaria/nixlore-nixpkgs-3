From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 17.03.0 -> 17.03.1
Date: Tue, 04 Apr 2017 17:53:03 +0000
Message-ID: <24619.c291580154@nixpkgs.nixlore.dev>
In-Reply-To: <24619@nixpkgs.nixlore.dev>
References: <24619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24619#issuecomment-291580154
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus hum but in your PR there is just `docker` now (no stable/edge) ? 17.04 is about to ship (RC2 is on) so we'll update this soon, but as it is an edge, I think it should be "another" name for it. Might be a bit redondant but I don't see another way to "mimic" the channel behaviour.

17.04 will be edge, 17.05 will be edge, 17.06 will be stable (and edge user should get it even though it's not an edge).. On other OSes (like debian) it works because it's using multiple repositories but.. for NixOS I don't think we can do that.
