From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] test all postgresql versions, test server restart (#1735)
Date: Mon, 13 Feb 2017 02:04:39 +0000
Message-ID: <22655.c279277484@nixpkgs.nixlore.dev>
In-Reply-To: <22655@nixpkgs.nixlore.dev>
References: <22655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22655#issuecomment-279277484
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've raised this concern before, but do we really need all those versions lying around? I think it's good to test whichever versions we do have around, so this PR is still valuable, but are there compelling reasons for folks to use older versions of postgres? The usual policy is to not keep older versions of packages around unless we have other packages in nixpkgs with strict dependencies on the older stuff.
