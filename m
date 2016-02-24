From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Gazebo multi-robot simulator and dependencies to nixpkgs
Date: Wed, 24 Feb 2016 19:15:05 +0000
Message-ID: <13085.c188412639@nixpkgs.nixlore.dev>
In-Reply-To: <13085@nixpkgs.nixlore.dev>
References: <13085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13085#issuecomment-188412639
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, one more thing that hit me after reading @the-kenny's comments and your explanation:

Are these libraries intended for general use or are they just usable by or within gazebo? In the latter case it would probably make sense to give them their own attribute in `all-packages.nix` to group them like `gitAndTools` or `gst_all`. This keeps the global namespace clean. :wink: 

What do you think?
