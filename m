From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Wed, 19 Apr 2017 19:48:17 +0000
Message-ID: <24964.r33601233@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#pullrequestreview-33601233
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aside from the (open?) question regarding `/nix/var/nix/profiles/system/activate`, this looks good to me.

I think it's reasonable to refactor the `filterFn` and other channel bits in a follow up.

Reviewed-by: cstrahan <cstrahan@users.noreply.github.com>
