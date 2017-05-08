From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Mon, 08 May 2017 10:40:11 +0000
Message-ID: <21906.c299833383@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-299833383
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rht I agree that having a single style would be great. However:

* historically, it's been quite hard to get large scale sweeping changes merged
* i personally think that the *gain* here is quite minor. We could add documentation about a "preferred" style though, to make adding new packages easier.

Or is there some huge benefit this change brings that I overlooked?
