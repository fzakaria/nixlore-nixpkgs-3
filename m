From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: automatically generate modules documentation
Date: Wed, 27 Apr 2016 20:40:50 +0000
Message-ID: <15025.c215221191@nixpkgs.nixlore.dev>
In-Reply-To: <15025@nixpkgs.nixlore.dev>
References: <15025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15025#issuecomment-215221191
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch looks good to me, except for the addition of the `mkMerge`, but I think this is an issue of the module system where we could give some extra meaning to a top-level `meta` attribute.
