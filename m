From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 17:45:36 +0000
Message-ID: <26596.c311433337@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311433337
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0001 Ah, I wasn't aware of that option. I see `with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau ]` is suggested as an example setting, and I see that "vdpau" is in the binary when I grep the tree.

Out of curriousity, what do you have set for `opengl.extraPackages`?
