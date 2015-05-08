From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: update default version to 4.9
Date: Fri, 08 May 2015 14:24:10 +0000
Message-ID: <7738.c100246293@nixpkgs.nixlore.dev>
In-Reply-To: <7738@nixpkgs.nixlore.dev>
References: <7738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7738#issuecomment-100246293
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's actually not what staging is for. Staging is to combine changes that are unlikely to cause breakage: http://comments.gmane.org/gmane.linux.distributions.nixos/13447

Major GCC updates typically break dozens or hundreds of packages, so that should definitely be done in a separate branch.
