From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: write config to additional config file
Date: Fri, 28 Jun 2019 17:59:02 +0000
Message-ID: <63900.c506824989@nixpkgs.nixlore.dev>
In-Reply-To: <63900@nixpkgs.nixlore.dev>
References: <63900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63900#issuecomment-506824989
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked in a VM whether config changes actually work and confirmed several cases like invalid dbpass files and deployed this to my personal Nextcloud after that to check this with an existing environment and to ensure that this doesn't break any existing setups.

However it would be great if more people could take a look at this :)

@GrahamcOfBorg test nextcloud
