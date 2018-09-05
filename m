From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] some `recurseIntoAttrs` hackery
Date: Wed, 05 Sep 2018 18:10:19 +0000
Message-ID: <45841.c418827539@nixpkgs.nixlore.dev>
In-Reply-To: <45841@nixpkgs.nixlore.dev>
References: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841#issuecomment-418827539
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `recurseIntoAttrs` is an ugly name. Something like `enableAllPackages` would be more descriptive.
